From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imv: 4.4.0 -> 4.5.0
Date: Wed, 21 Feb 2024 15:21:32 +0000
Message-ID: <290398.rc1497779246@nixpkgs.nixlore.dev>
In-Reply-To: <290398.rc1497572864@nixpkgs.nixlore.dev>
References: <290398@nixpkgs.nixlore.dev> <290398.rc1497572864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290398#discussion_r1497779246
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/imv/default.nix b/pkgs/applications/graphics/imv/default.nix
> @@ -17,10 +17,10 @@
> [...]
>  , wayland
>  # "libnsgif" is disabled until https://todo.sr.ht/~exec64/imv/55 is solved
> -, withBackends ? [ "freeimage" "libtiff" "libjpeg" "libpng" "librsvg" "libheif" ]
> -, freeimage
> +, withBackends ? [ "libtiff" "libjpeg" "libpng" "librsvg" "libheif" ]
>  , libtiff
>  , libjpeg_turbo
> +, libjxl

yes, thanks, done
