From: "bloominstrong" <bloominstrong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] game-music-emu: 0.6.3 -> 0.6.4 | source migration
Date: Wed, 11 Jun 2025 12:42:31 +0000
Message-ID: <415836.rc2140034090@nixpkgs.nixlore.dev>
In-Reply-To: <415836.rc2139972157@nixpkgs.nixlore.dev>
References: <415836@nixpkgs.nixlore.dev> <415836.rc2139972157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415836#discussion_r2140034090
X-GitHub-Login: bloominstrong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/game-music-emu/package.nix b/pkgs/by-name/ga/game-music-emu/package.nix
> @@ -1,25 +1,17 @@
> [...]
> -  lib,
> -  stdenv,
> -  fetchurl,
> -  cmake,
> -  removeReferencesTo,
> -  zlib,
> -}:
> +{ lib, stdenv, fetchFromGitHub, cmake, removeReferencesTo, zlib, }:

Ahh I did not realise nixfmt was still defaulting to nixfmt-classic. fixed with nixfmt-rfc-style now.
