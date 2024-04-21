From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stormlib: 9.22 -> 9.23
Date: Sun, 21 Apr 2024 00:05:45 +0000
Message-ID: <305444.rc1573465785@nixpkgs.nixlore.dev>
In-Reply-To: <305444.rc1573139018@nixpkgs.nixlore.dev>
References: <305444@nixpkgs.nixlore.dev> <305444.rc1573139018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305444#discussion_r1573465785
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stormlib/package.nix b/pkgs/by-name/st/stormlib/package.nix
> @@ -1,41 +1,60 @@
> -{ lib, stdenv, fetchFromGitHub, cmake, bzip2, libtomcrypt, zlib, darwin }:
> +{
> +  lib,

nixfmt has introduced a new style as per rfc 166.
