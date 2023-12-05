From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: Add mingw32 hostPlatform build support.
Date: Tue, 05 Dec 2023 17:35:26 +0000
Message-ID: <272117.rc1416049746@nixpkgs.nixlore.dev>
In-Reply-To: <272117.rc1414719967@nixpkgs.nixlore.dev>
References: <272117@nixpkgs.nixlore.dev> <272117.rc1414719967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272117#discussion_r1416049746
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
> @@ -1,14 +1,24 @@
> -{ lib, stdenv, fetchurl
> -, buildPackages, pkgsHostHost
> -, pkg-config, which, makeWrapper
> -, zlib, bzip2, brotli, libpng, gnumake, glib
> +{ lib

Do you want me to change the commit message to,

freetype: Add mingw32 hostPlatform build support. Also formatted using `nixpkgs-fmt`.
