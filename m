From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Fri, 01 Nov 2024 12:47:14 +0000
Message-ID: <332699.rc1825780761@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1825236623@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1825236623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1825780761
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

> If you remove the lib.mkDefault, people would have to use mkForce as if to say "I know what I'm doing". How does that sound?

This sounds acceptable to me.
