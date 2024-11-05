From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factorio: Add rcon paremeters to NixOS module
Date: Tue, 05 Nov 2024 23:59:57 +0000
Message-ID: <352267.rc1830226660@nixpkgs.nixlore.dev>
In-Reply-To: <352267.rc1827633029@nixpkgs.nixlore.dev>
References: <352267@nixpkgs.nixlore.dev> <352267.rc1827633029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352267#discussion_r1830226660
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
> @@ -283,6 +283,23 @@ in
>            Autosaving on connected Windows clients will be disabled regardless of autosave_only_on_server option.
>          '';
>        };
> +      rConPassword = lib.mkOption {
> +        type = lib.types.nullOr lib.types.str;
> +        default = null;
> +        description = ''
> +          Sets the rcon server password.

thanks; if you find it tricky I'm happy to try to come up with an implementation tomorrow or so; I haven't used submodules before either but I'm pretty sure I've seen examples around
