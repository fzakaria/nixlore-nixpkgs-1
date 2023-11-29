From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.7.3 -> 3.8.0
Date: Wed, 29 Nov 2023 10:00:25 +0000
Message-ID: <267990.c1831577384@nixpkgs.nixlore.dev>
In-Reply-To: <267990@nixpkgs.nixlore.dev>
References: <267990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267990#issuecomment-1831577384
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @l0b0 , would you please apply this change to disable benchmark tests ?
> 
> ```
> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> index 43a80425c4fd..5133f9438ab9 100644
> --- a/pkgs/development/libraries/gdal/default.nix
> +++ b/pkgs/development/libraries/gdal/default.nix
> @@ -221,6 +221,9 @@ stdenv.mkDerivation (finalAttrs: {
>      "gcore/vsis3.py"
>      "gdrivers/gdalhttp.py"
>      "gdrivers/wms.py"
> +
> +    # disable benchmarks
> +    "benchmark/*"
>    ];
>    disabledTests = [
>      # tests that attempt to make network requests
> ```

@l0b0 , you lost this change when you did last force push. Would you please fix it ?
