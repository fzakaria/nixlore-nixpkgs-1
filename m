From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzip: fix mingw regression
Date: Thu, 29 Feb 2024 22:28:54 +0000
Message-ID: <292137.rc1508266352@nixpkgs.nixlore.dev>
In-Reply-To: <292137.rc1508161696@nixpkgs.nixlore.dev>
References: <292137@nixpkgs.nixlore.dev> <292137.rc1508161696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292137#discussion_r1508266352
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/lzip/default.nix b/pkgs/tools/compression/lzip/default.nix
> @@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
>  
>    patches = lib.optionals stdenv.hostPlatform.isMinGW [
>      ./mingw-install-exe-file.patch
> +    ./mingw-mkdir-one-argument.patch

fixed
