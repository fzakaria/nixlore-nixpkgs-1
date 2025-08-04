From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openmw: 0.48.0 -> 0.49.0
Date: Mon, 04 Aug 2025 07:40:11 +0000
Message-ID: <422562.rc2250667177@nixpkgs.nixlore.dev>
In-Reply-To: <422562.patch.a58b98e968e4@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev> <422562.patch.a58b98e968e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562#discussion_r2250667177
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openmw/default.nix b/pkgs/games/openmw/default.nix
> @@ -3,46 +3,52 @@
> [...]
> +    patches = (oldAttrs.patches or [ ]) ++ [
>        (fetchpatch {
>          # Darwin: Without this patch, OSG won't build osgdb_png.so, which is required by OpenMW.
>          name = "darwin-osg-plugins-fix.patch";
> -        url = "https://gitlab.com/OpenMW/openmw-dep/-/raw/0abe3c9c3858211028d881d7706813d606335f72/macos/osg.patch";
> -        sha256 = "sha256-/CLRZofZHot8juH78VG1/qhTHPhy5DoPMN+oH8hC58U=";
> +        url = "https://gitlab.com/OpenMW/openmw-dep/-/raw/1305497c009dc0e7a6a70fe14f0a2f92b96cbcb4/macos/osg.patch";
> +        sha256 = "sha256-G8Y+fnR6FRGxECWrei/Ixch3A3PkRfH6b5q9iawsSCY=";

sha256 -> hash
