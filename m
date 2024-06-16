From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LASzip{,2}: rename to laszip{,_2}
Date: Sun, 16 Jun 2024 15:26:22 +0000
Message-ID: <320290.rc1641905132@nixpkgs.nixlore.dev>
In-Reply-To: <320290.patch.ad99f94c466c@nixpkgs.nixlore.dev>
References: <320290@nixpkgs.nixlore.dev> <320290.patch.ad99f94c466c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320290#discussion_r1641905132
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libLAS/default.nix b/pkgs/development/libraries/libLAS/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchurl, fetchpatch, boost, cmake, libgeotiff, libtiff, LASzip2, fixDarwinDylibNames }:
> +{ lib, stdenv, fetchurl, fetchpatch, boost, cmake, libgeotiff, libtiff, laszip2, fixDarwinDylibNames }:

```suggestion
{ lib, stdenv, fetchurl, fetchpatch, boost, cmake, libgeotiff, libtiff, laszip_2, fixDarwinDylibNames }:
```

and through the rest of the file
