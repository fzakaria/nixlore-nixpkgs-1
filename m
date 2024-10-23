From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: re-export unwrapped parameters
Date: Wed, 23 Oct 2024 14:39:14 +0000
Message-ID: <349247.rc1812930864@nixpkgs.nixlore.dev>
In-Reply-To: <349247.rc1804815883@nixpkgs.nixlore.dev>
References: <349247@nixpkgs.nixlore.dev> <349247.rc1804815883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349247#discussion_r1812930864
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped-ltr.nix b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
> @@ -6,8 +6,8 @@
>  , wrapGAppsHook3
>  , wrapQtAppsHook
>  
> -, withGrass ? true
> -, withWebKit ? false
> +, withGrass
> +, withWebKit

Yes I meant to duplicate the default values so that overwritting the unwrapped package stays easy. Not a big deal, we need to find a better solution for all this anyway...
