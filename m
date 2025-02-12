From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.odc-geo: init at 0.4.9
Date: Wed, 12 Feb 2025 12:54:56 +0000
Message-ID: <381418.rc1952593656@nixpkgs.nixlore.dev>
In-Reply-To: <381418.rc1952489199@nixpkgs.nixlore.dev>
References: <381418@nixpkgs.nixlore.dev> <381418.rc1952489199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381418#discussion_r1952593656
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/odc-geo/default.nix b/pkgs/development/python-modules/odc-geo/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    "odc.geo"
> +    "odc.geo.xr"
> +  ];
> +
> +  meta = with lib; {
> +    description = "This library combines geometry shape classes from `shapely` with CRS from
> +    `pyproj` to provide a number of data types and utilities useful for working
> +    with geospatial metadata and geo-registered `xarray` rasters.";

Thanks @GaetanLepage !

I have changed the above to be `longDescription` instead and added a concise `description` for the package.
