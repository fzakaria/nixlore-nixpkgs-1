From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmic{,-qt}: enable OpenCV, OpenMP (Clang) and X11
Date: Tue, 17 Sep 2024 23:54:12 +0000
Message-ID: <340855.rc1764223466@nixpkgs.nixlore.dev>
In-Reply-To: <340855.rc1751015176@nixpkgs.nixlore.dev>
References: <340855@nixpkgs.nixlore.dev> <340855.rc1751015176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340855#discussion_r1764223466
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gm/gmic/package.nix b/pkgs/by-name/gm/gmic/package.nix
> @@ -55,18 +58,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    llvmPackages.openmp
>    ];
>  
>    cmakeFlags = [
>      (lib.cmakeBool "BUILD_LIB_STATIC" false)
>      (lib.cmakeBool "ENABLE_CURL" false)
>      (lib.cmakeBool "ENABLE_DYNAMIC_LINKING" true)
> +    (lib.cmakeBool "ENABLE_OPENCV" true)

OK then.
