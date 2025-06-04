From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Wed, 04 Jun 2025 00:01:41 +0000
Message-ID: <406740.rc2125146936@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2124981082@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2124981082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2125146936
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/schema.nix b/pkgs/development/cuda-modules/_cuda/db/schema.nix
> @@ -0,0 +1,608 @@
> [...]
> +                        default = null;
> +                        description = ''
> +                          `∷ VersionString`
> +
> +                          Package or product ${name} must be `versionAtLeast version ${name}.version`.
> +                        '';
> +                      };
> +                    };

They are not filtered out for `_cuda.db`, but they are for `_rawManifests.export`
