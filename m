From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: re-export unwrapped parameters
Date: Thu, 17 Oct 2024 13:43:31 +0000
Message-ID: <349247.rc1804815883@nixpkgs.nixlore.dev>
In-Reply-To: <349247.patch.43012a8149bf@nixpkgs.nixlore.dev>
References: <349247@nixpkgs.nixlore.dev> <349247.patch.43012a8149bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349247#discussion_r1804815883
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

That's a detail, but we could have kept the default values there, sometimes I directly use the unwrapped version so that it's easier to override other stuff.

Thanks for this PR anyway!
