From: "coffeeispower" <coffeeispower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bombsquad: init at 1.7.33
Date: Sat, 02 Mar 2024 19:01:16 +0000
Message-ID: <292694.rc1510021683@nixpkgs.nixlore.dev>
In-Reply-To: <292694.rc1510014563@nixpkgs.nixlore.dev>
References: <292694@nixpkgs.nixlore.dev> <292694.rc1510014563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292694#discussion_r1510021683
X-GitHub-Login: coffeeispower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bombsquad/package.nix b/pkgs/by-name/bo/bombsquad/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +      icon = fetchurl {
> +        url = "https://www.froemling.net/wp-content/uploads/2018/02/icon_clipped-1-150x150.png";
> +        hash = "sha256-x08rekyPzHe2FdQzo1EIZ3Rgg/OAcTbWCHoiKuGRBvU=";
> +      };
> +      comment = finalAttrs.meta.description;
> +      desktopName = "Bombsquad";
> +      genericName = "Bombsquad";
> +      startupWMClass = ".bombsquad-wrapped";

It is needed so that the desktop environments can associate the application window with the app shortcut. Without that it will it show a different icon and you will end up with multiple icons on your dock. I just copy pasted the class that hyprland gave me in `hyprctl clients` command.
