From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimx: unstable -> 8.0
Date: Wed, 28 Aug 2024 07:55:36 +0000
Message-ID: <336754.rc1734175465@nixpkgs.nixlore.dev>
In-Reply-To: <336754.rc1728968096@nixpkgs.nixlore.dev>
References: <336754@nixpkgs.nixlore.dev> <336754.rc1728968096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336754#discussion_r1734175465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gimx/default.nix b/pkgs/games/gimx/default.nix
> @@ -1,13 +1,16 @@
> -{ stdenv, lib, fetchFromGitHub, fetchpatch
> -, makeWrapper, curl, libusb1, xorg, libxml2
> -, ncurses5, bluez, libmhash, gimxPdpGamepad ? false }:
> +{ stdenv, lib, fetchFromGitHub, fetchpatch, makeWrapper, curl, libusb1, bluez, libxml2, ncurses5, libmhash, xorg }:
>  
>  let
> +  gimx-pdp = false;

Then this is currently dead code which we don't want to accumulate. We always have the git history to recover it.
