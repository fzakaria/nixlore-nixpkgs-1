From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis-ltr: 3.28.15 -> 3.34.4
Date: Fri, 15 Mar 2024 16:54:54 +0000
Message-ID: <296119.rc1526575948@nixpkgs.nixlore.dev>
In-Reply-To: <296119.rc1526571430@nixpkgs.nixlore.dev>
References: <296119@nixpkgs.nixlore.dev> <296119.rc1526571430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296119#discussion_r1526575948
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped-ltr.nix b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
> @@ -76,14 +77,14 @@ let
>      urllib3
>    ];
>  in mkDerivation rec {
> -  version = "3.28.15";
> -  pname = "qgis-ltr-unwrapped";
> +  version = "3.34.4";
> +  pname = "qgis-unwrapped";

Excellent catch @sikmir !
