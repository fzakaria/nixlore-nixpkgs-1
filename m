From: "willbou1" <willbou1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-discord: init
Date: Wed, 20 Nov 2024 17:16:14 +0000
Message-ID: <355025.rc1850710342@nixpkgs.nixlore.dev>
In-Reply-To: <355025.rc1849351987@nixpkgs.nixlore.dev>
References: <355025@nixpkgs.nixlore.dev> <355025.rc1849351987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355025#discussion_r1850710342
X-GitHub-Login: willbou1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
> @@ -0,0 +1,469 @@
> [...]
> +        type = lib.types.path;
> +        readOnly = true;
> +        description = ''
> +          Path to the yaml registration file of the appservice.
> +        '';
> +      };
> +
> +      registerToSynapse = lib.mkOption {

This is now solved and I just configured a nix LSP so that I don't make this kind of mistakes anymore. Thank you again
