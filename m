From: "willbou1" <willbou1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-discord: init
Date: Wed, 20 Nov 2024 17:05:34 +0000
Message-ID: <355025.rc1850696146@nixpkgs.nixlore.dev>
In-Reply-To: <355025.rc1849353516@nixpkgs.nixlore.dev>
References: <355025@nixpkgs.nixlore.dev> <355025.rc1849353516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355025#discussion_r1850696146
X-GitHub-Login: willbou1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
> @@ -0,0 +1,469 @@
> [...]
> +              };
> +
> +              verification_levels = {
> +                receive = "cross-signed-tofu";
> +                send = "cross-signed-tofu";
> +                share = "cross-signed-tofu";
> +              };
> +            };

This is already what mautrix-meta does, but we could add a bool option to harden the default settings
