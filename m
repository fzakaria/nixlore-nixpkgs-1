From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/exwm: fix services.xserver.windowManager.exwm.enable option
Date: Wed, 04 Dec 2024 10:56:56 +0000
Message-ID: <361714.rc1869229347@nixpkgs.nixlore.dev>
In-Reply-To: <361714.patch.c82bf9527438@nixpkgs.nixlore.dev>
References: <361714@nixpkgs.nixlore.dev> <361714.patch.c82bf9527438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361714#discussion_r1869229347
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/exwm.nix b/nixos/modules/services/x11/window-managers/exwm.nix
> @@ -32,11 +27,6 @@ in
>            before loading the default config.
>          '';
>        };
> -      enableDefaultConfig = mkOption {
> -        default = true;
> -        type = lib.types.bool;
> -        description = "Enable an uncustomised exwm configuration.";
> -      };

Can you add a `mkRemovedOptionModule` here?
