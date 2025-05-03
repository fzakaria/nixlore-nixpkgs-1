From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: fix build
Date: Sat, 03 May 2025 05:46:04 +0000
Message-ID: <403400.rc2072326504@nixpkgs.nixlore.dev>
In-Reply-To: <403400.patch.556f921837d6@nixpkgs.nixlore.dev>
References: <403400@nixpkgs.nixlore.dev> <403400.patch.556f921837d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403400#discussion_r2072326504
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdal/package.nix b/pkgs/by-name/gd/gdal/package.nix
> @@ -292,6 +292,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ lib.optionals stdenv.hostPlatform.isDarwin [
>        # flaky on macos
>        "test_rda_download_queue"
> +      "test_ogr_gpkg_arrow_stream_huge_array"

```suggestion
      # https://github.com/OSGeo/gdal/commit/fa0ac7544af837613e9831d4d2841dd6bf735e1f
      "test_ogr_gpkg_arrow_stream_huge_array"
```
