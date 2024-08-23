From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimx: unstable -> 8.0
Date: Fri, 23 Aug 2024 13:22:34 +0000
Message-ID: <336754.rc1728968096@nixpkgs.nixlore.dev>
In-Reply-To: <336754.patch.2c6ed115122c@nixpkgs.nixlore.dev>
References: <336754@nixpkgs.nixlore.dev> <336754.patch.2c6ed115122c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336754#discussion_r1728968096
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

If this is not configurable, we might as well drop the code related to it.
