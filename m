From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: move to openexr_3
Date: Wed, 22 Jan 2025 18:20:07 +0000
Message-ID: <375163.rc1925771731@nixpkgs.nixlore.dev>
In-Reply-To: <375163.rc1925522861@nixpkgs.nixlore.dev>
References: <375163@nixpkgs.nixlore.dev> <375163.rc1925522861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375163#discussion_r1925771731
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ImageMagick/default.nix b/pkgs/applications/graphics/ImageMagick/default.nix
> @@ -13,7 +13,7 @@
>  , libjpegSupport ? true, libjpeg
>  , djvulibreSupport ? true, djvulibre
>  , lcms2Support ? true, lcms2
> -, openexrSupport ? !stdenv.hostPlatform.isMinGW, openexr
> +, openexrSupport ? !stdenv.hostPlatform.isMinGW, openexr_3

Might not be. In my case, there was already an entry in `all-packages.nix`. Your mileage may vary.
