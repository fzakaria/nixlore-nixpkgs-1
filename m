From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.gdalcubes: fixed build
Date: Sat, 02 Mar 2024 21:32:06 +0000
Message-ID: <292792.rc1510080019@nixpkgs.nixlore.dev>
In-Reply-To: <292792.rc1510078213@nixpkgs.nixlore.dev>
References: <292792@nixpkgs.nixlore.dev> <292792.rc1510078213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292792#discussion_r1510080019
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -395,6 +395,7 @@ let
>      RcppZiggurat = [ pkgs.gsl ];
>      reprex = [ pkgs.which ];
>      rgdal = with pkgs; [ proj.dev gdal ];
> +    gdalcubes = [ pkgs.pkg-config pkgs.proj pkgs.gdal pkgs.sqlite.dev pkgs.netcdf ];

done, that is indeed cleaner!
