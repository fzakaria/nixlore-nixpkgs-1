From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Fri, 13 Sep 2024 08:48:43 +0000
Message-ID: <332699.rc1758458384@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1757137948@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1757137948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1758458384
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/taler/exchange.nix b/nixos/modules/services/taler/exchange.nix
> @@ -0,0 +1,242 @@
> [...]
> +            };
> +          };
> +        };
> +      };
> +      default = { };
> +    };
> +    enableAccounts = lib.mkOption {
> +      type = lib.types.listOf lib.types.path;

There is one instance of `with lib` in `nixos/modules/services/taler/module.nix`. I'll remove it.
