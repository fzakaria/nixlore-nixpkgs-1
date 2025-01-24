From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu-utils: enable crypto support
Date: Fri, 24 Jan 2025 14:56:22 +0000
Message-ID: <376394.rc1928821669@nixpkgs.nixlore.dev>
In-Reply-To: <376394.patch.44bbc61a1271@nixpkgs.nixlore.dev>
References: <376394@nixpkgs.nixlore.dev> <376394.patch.44bbc61a1271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376394#discussion_r1928821669
X-GitHub-Login: alyssais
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

Removing unused arguments would ideally be a separate commit.
