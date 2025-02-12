From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.odc-geo: init at 0.4.9
Date: Wed, 12 Feb 2025 13:41:28 +0000
Message-ID: <381418.rc1952670272@nixpkgs.nixlore.dev>
In-Reply-To: <381418.patch.af9d267b586d@nixpkgs.nixlore.dev>
References: <381418@nixpkgs.nixlore.dev> <381418.patch.af9d267b586d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381418#discussion_r1952670272
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/odc-geo/default.nix b/pkgs/development/python-modules/odc-geo/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    "odc.geo.xr"
> +  ];
> +
> +  meta = {
> +    description = "GeoBox and geometry utilities extracted from datacube-core";
> +    longDescription = "This library combines geometry shape classes from `shapely` with CRS from
> +    `pyproj` to provide a number of data types and utilities useful for working
> +    with geospatial metadata and geo-registered `xarray` rasters.";

```suggestion
    longDescription = ''
      This library combines geometry shape classes from `shapely` with CRS from
      `pyproj` to provide a number of data types and utilities useful for working
      with geospatial metadata and geo-registered `xarray` rasters.
    '';
```
