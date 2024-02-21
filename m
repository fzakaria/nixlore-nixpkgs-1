From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdal: Test LERC support
Date: Wed, 21 Feb 2024 04:48:17 +0000
Message-ID: <290292.rc1496900016@nixpkgs.nixlore.dev>
In-Reply-To: <290292.rc1496862539@nixpkgs.nixlore.dev>
References: <290292@nixpkgs.nixlore.dev> <290292.rc1496862539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290292#discussion_r1496900016
X-GitHub-Login: l0b0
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

Once LERC support works I want to check whether removing this changes anything. That is, once we change the rest of the derivation to fix LERC support, is this line redundant?
