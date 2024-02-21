From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdal: Test LERC support
Date: Wed, 21 Feb 2024 03:51:46 +0000
Message-ID: <290292.rc1496862539@nixpkgs.nixlore.dev>
In-Reply-To: <290292.patch.de01ad8151b3@nixpkgs.nixlore.dev>
References: <290292@nixpkgs.nixlore.dev> <290292.patch.de01ad8151b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290292#discussion_r1496862539
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -166,7 +169,7 @@ stdenv.mkDerivation (finalAttrs: {
>        giflib
>        libjpeg
>        json_c
> -      lerc
> +      lerc # TODO: Remove?

Why remove it?
