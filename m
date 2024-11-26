From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Tue, 26 Nov 2024 15:20:14 +0000
Message-ID: <332699.rc1858741357@nixpkgs.nixlore.dev>
In-Reply-To: <332699.patch.ee64681a635b@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.patch.ee64681a635b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1858741357
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/finance/taler/exchange.nix b/nixos/modules/services/finance/taler/exchange.nix
> @@ -0,0 +1,148 @@
> [...]
> +              internal = true;
> +              default = "postgres:///taler-exchange-httpd";
> +              description = "Database connection URI.";
> +            };
> +          };
> +        };
> +      };
> +      default = { };

I think adding a full example to the `services.taler.${component}.settings.${component}` would be a big value add.
The nixos manual only kind of half-documents these things as it stands.
So sneaking in a full example somewhere is nice.

Either here or in `services.taler.${component}.settings` maybe?
