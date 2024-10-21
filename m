From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: re-export unwrapped parameters
Date: Mon, 21 Oct 2024 09:05:52 +0000
Message-ID: <349247.rc1808382795@nixpkgs.nixlore.dev>
In-Reply-To: <349247.rc1804815883@nixpkgs.nixlore.dev>
References: <349247@nixpkgs.nixlore.dev> <349247.rc1804815883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349247#discussion_r1808382795
X-GitHub-Login: imincik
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

I didn't want to duplicate default values, and they where needed in in wrapped package (otherwise it didn't evaluate).
