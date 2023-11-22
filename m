From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgeotiff: add geospatial team to maintainers
Date: Wed, 22 Nov 2023 13:55:35 +0000
Message-ID: <267605.rc1402092822@nixpkgs.nixlore.dev>
In-Reply-To: <267605.rc1402060588@nixpkgs.nixlore.dev>
References: <267605@nixpkgs.nixlore.dev> <267605.rc1402060588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267605#discussion_r1402092822
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgeotiff/default.nix b/pkgs/development/libraries/libgeotiff/default.nix
> @@ -38,12 +38,12 @@ stdenv.mkDerivation rec {
> [...]
>    #hardeningDisable = [ "format" ];
>  
> -  meta = {
> +  meta = with lib; {
>      description = "Library implementing attempt to create a tiff based interchange format for georeferenced raster imagery";
>      homepage = "https://github.com/OSGeo/libgeotiff";
>      changelog = "https://github.com/OSGeo/libgeotiff/blob/${src.rev}/libgeotiff/NEWS";
>      license = lib.licenses.mit;

Fixed that. Thank you.
