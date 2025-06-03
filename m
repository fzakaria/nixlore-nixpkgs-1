From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 23:46:12 +0000
Message-ID: <406740.rc2125130385@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2124812071@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2124812071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2125130385
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/json.nix b/pkgs/development/cuda-modules/_cuda/db/json.nix
> @@ -0,0 +1,294 @@
> [...]
> +          package.outputs.${pname} =
> +            lib.filterAttrs (_: enable: enable)
> +              rawPackage.outputs or { out = true; };
> +          package.systemsNv.${pname}.${systemNv} = 1;
> +          system.nvidia.${systemNv} = 1;
> +        }
> +      ]
> +    ))

Yeah I think so
