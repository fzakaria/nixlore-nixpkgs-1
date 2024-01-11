From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: add java bindings
Date: Thu, 11 Jan 2024 18:22:54 +0000
Message-ID: <280279.rc1449241843@nixpkgs.nixlore.dev>
In-Reply-To: <280279.patch.370afc7cced5@nixpkgs.nixlore.dev>
References: <280279@nixpkgs.nixlore.dev> <280279.patch.370afc7cced5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280279#discussion_r1449241843
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/tests.nix b/pkgs/development/libraries/gdal/tests.nix
> @@ -1,44 +1,57 @@
> [...]
> +  # test formats
> +  ogrinfo --formats \
> +    | grep 'GPKG.*GeoPackage'
> +
> +  gdalinfo --formats \
> +    | grep 'GTiff.*GeoTIFF'
> +
> +  # test java bindings

Would you please move java binding tests to the very bottom of the test script ?
