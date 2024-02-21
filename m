From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdal: Test LERC support
Date: Wed, 21 Feb 2024 22:02:15 +0000
Message-ID: <290292.rc1498367201@nixpkgs.nixlore.dev>
In-Reply-To: <290292.rc1496862828@nixpkgs.nixlore.dev>
References: <290292@nixpkgs.nixlore.dev> <290292.rc1496862828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290292#discussion_r1498367201
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -103,6 +104,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DGDAL_USE_INTERNAL_LIBS=OFF"
>      "-DGEOTIFF_INCLUDE_DIR=${lib.getDev libgeotiff}/include"
>      "-DGEOTIFF_LIBRARY_RELEASE=${lib.getLib libgeotiff}/lib/libgeotiff${stdenv.hostPlatform.extensions.sharedLibrary}"
> +    "-DLERC_INCLUDE_DIR=${lib.getDev lerc}/include" # TODO: GEOTIFF, GIF, JPEG, JSONC, LERC, OPENCAD, PNG, QHULL, TIFF, ZLIB

It's a reminder for me to make sure all the internal libraries are linked and tested.
