From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scrutiny: init at 0.7.2 (+nix module, tests)
Date: Wed, 21 Feb 2024 01:41:32 +0000
Message-ID: <289934.rc1496760571@nixpkgs.nixlore.dev>
In-Reply-To: <289934.patch.88d637c6dd82@nixpkgs.nixlore.dev>
References: <289934@nixpkgs.nixlore.dev> <289934.patch.88d637c6dd82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289934#discussion_r1496760571
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/scrutiny.nix b/nixos/modules/services/monitoring/scrutiny.nix
> @@ -0,0 +1,220 @@
> [...]
> +            };
> +          };
> +        };
> +      };
> +    };
> +  };
> +
> +  config = {

Everything here should be under the `structiny.enable` conditional
