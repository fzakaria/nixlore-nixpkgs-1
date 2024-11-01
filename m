From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Fri, 01 Nov 2024 11:36:04 +0000
Message-ID: <332699.rc1825724928@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1825236623@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1825236623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1825724928
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/taler/module.nix b/nixos/modules/services/taler/module.nix
> @@ -0,0 +1,108 @@
> [...]
> +              default = "\${CACHE_DIRECTORY}/";
> +            };
> +            TALER_RUNTIME_DIR = lib.mkOption {
> +              type = lib.types.str;
> +              internal = true;
> +              default = cfg.runtimeDir;
> +            };
> +          };

I don't know if normal users should change these options as functionality can break if they're misconfigured.
