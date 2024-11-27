From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lnav: add prql support
Date: Wed, 27 Nov 2024 20:24:08 +0000
Message-ID: <349284.rc1861210078@nixpkgs.nixlore.dev>
In-Reply-To: <349284.patch.13cbe83728ed@nixpkgs.nixlore.dev>
References: <349284@nixpkgs.nixlore.dev> <349284.patch.13cbe83728ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349284#discussion_r1861210078
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ln/lnav/package.nix b/pkgs/by-name/ln/lnav/package.nix
> @@ -48,10 +54,16 @@ stdenv.mkDerivation rec {
>      readline
>      sqlite
>      curl
> -    gpm

removed temporarily to be able to build
