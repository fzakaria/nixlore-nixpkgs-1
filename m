From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bombsquad: init at 1.7.33
Date: Sat, 02 Mar 2024 18:07:54 +0000
Message-ID: <292694.rc1510014563@nixpkgs.nixlore.dev>
In-Reply-To: <292694.patch.c0fe0d98b9d7@nixpkgs.nixlore.dev>
References: <292694@nixpkgs.nixlore.dev> <292694.patch.c0fe0d98b9d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292694#discussion_r1510014563
X-GitHub-Login: AndersonTorres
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

Is this needed? This name is an implementation detail of `makeWrapper`, not being API-stable.
