From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.36.00 -> 6.36.02
Date: Fri, 11 Jul 2025 16:48:15 +0000
Message-ID: <424032.rc2201276722@nixpkgs.nixlore.dev>
In-Reply-To: <424032.patch.83aa27cb0182@nixpkgs.nixlore.dev>
References: <424032@nixpkgs.nixlore.dev> <424032.patch.83aa27cb0182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424032#discussion_r2201276722
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
> @@ -165,18 +165,15 @@ stdenv.mkDerivation rec {
> [...]
> -      "-DCMAKE_INSTALL_LIBDIR=lib"
>        "-DClang_DIR=${clang}/lib/cmake/clang"
>        "-Dbuiltin_clang=OFF"
>        "-Dbuiltin_llvm=OFF"
>        "-Dfail-on-missing=ON"
>        "-Dfftw3=ON"
>        "-Dfitsio=OFF"
> -      "-Dgnuinstall=ON"

If we are already setting the directories, why is it bad to still pass gnuinstall? Do you have a comparison of the directory structures before and after this change?
