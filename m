From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ifcopenshell: 240611 -> 0.7.10, fix build and activate most tests
Date: Tue, 23 Jul 2024 16:39:23 +0000
Message-ID: <312381.rc1688379926@nixpkgs.nixlore.dev>
In-Reply-To: <312381.rc1605498905@nixpkgs.nixlore.dev>
References: <312381@nixpkgs.nixlore.dev> <312381.rc1605498905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312381#discussion_r1688379926
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ifcopenshell/default.nix b/pkgs/development/python-modules/ifcopenshell/default.nix
> @@ -1,15 +1,21 @@
> [...]
>  , swig
> +, mpfr
>  , pcre
>  , opencascade-occt
>  , opencollada
>  , libxml2
> +, hdf5
> +, zlib

I ordered alphabetically.
