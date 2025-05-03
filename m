From: "hugolgst" <hugolgst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: fix build
Date: Sat, 03 May 2025 08:33:34 +0000
Message-ID: <403400.rc2072350661@nixpkgs.nixlore.dev>
In-Reply-To: <403400.rc2072326504@nixpkgs.nixlore.dev>
References: <403400@nixpkgs.nixlore.dev> <403400.rc2072326504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403400#discussion_r2072350661
X-GitHub-Login: hugolgst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdal/package.nix b/pkgs/by-name/gd/gdal/package.nix
> @@ -292,6 +292,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ lib.optionals stdenv.hostPlatform.isDarwin [
>        # flaky on macos
>        "test_rda_download_queue"
> +      "test_ogr_gpkg_arrow_stream_huge_array"

thanks
