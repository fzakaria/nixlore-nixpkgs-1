From: "willbou1" <willbou1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-discord: init
Date: Fri, 22 Nov 2024 03:49:51 +0000
Message-ID: <355025.rc1853247911@nixpkgs.nixlore.dev>
In-Reply-To: <355025.rc1852493451@nixpkgs.nixlore.dev>
References: <355025@nixpkgs.nixlore.dev> <355025.rc1852493451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355025#discussion_r1853247911
X-GitHub-Login: willbou1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
> @@ -0,0 +1,469 @@
> [...]
> +}:
> +# This module is an adaptation of the module for mautrix-meta in the same directory
> +let
> +  settingsFormat = pkgs.formats.yaml { };
> +
> +  upperConfig = config;
> +  cfg = config.services.mautrix-discord;
> +  upperCfg = cfg;

You're right about both your comments. I'm deleting these as they're unnecessary. Thank you for pointing this out.
