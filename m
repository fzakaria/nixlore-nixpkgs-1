From: "hlad" <hlad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emulationstation: init module
Date: Tue, 18 Feb 2025 14:22:29 +0000
Message-ID: <375123.rc1959851881@nixpkgs.nixlore.dev>
In-Reply-To: <375123.rc1949791656@nixpkgs.nixlore.dev>
References: <375123@nixpkgs.nixlore.dev> <375123.rc1949791656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375123#discussion_r1959851881
X-GitHub-Login: hlad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/emulationstation.nix b/nixos/modules/services/x11/desktop-managers/emulationstation.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pkgs,
> +  ...
> +}:
> +
> +with lib;
> +
> +let
> +  cfg = config.services.xserver.desktopManager.emulationstation;

Aren't all desktopManagers under services.xserver section?
