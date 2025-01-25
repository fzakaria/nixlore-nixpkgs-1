From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu-utils: enable crypto support
Date: Sat, 25 Jan 2025 15:52:39 +0000
Message-ID: <376394.rc1929566724@nixpkgs.nixlore.dev>
In-Reply-To: <376394.rc1928821669@nixpkgs.nixlore.dev>
References: <376394@nixpkgs.nixlore.dev> <376394.rc1928821669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376394#discussion_r1929566724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -1,6 +1,6 @@
> -{ lib, stdenv, fetchurl, fetchpatch, python3Packages, zlib, pkg-config, glib, overrideSDK, buildPackages
> -, pixman, vde2, alsa-lib, flex, pcre2
> -, bison, lzo, snappy, libaio, libtasn1, gnutls, nettle, curl, dtc, ninja, meson, perl
> +{ lib, stdenv, fetchurl, fetchpatch, python3Packages, zlib, pkg-config, glib, buildPackages
> +, pixman, vde2, alsa-lib, flex
> +, bison, lzo, snappy, libaio, libtasn1, gnutls, curl, dtc, ninja, meson, perl

not that it matters but whatever
