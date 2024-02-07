From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ir.lv2: use new src
Date: Wed, 07 Feb 2024 11:00:29 +0000
Message-ID: <286798.rc1481297079@nixpkgs.nixlore.dev>
In-Reply-To: <286798.rc1480589095@nixpkgs.nixlore.dev>
References: <286798@nixpkgs.nixlore.dev> <286798.rc1480589095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286798#discussion_r1481297079
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ir.lv2/default.nix b/pkgs/applications/audio/ir.lv2/default.nix
> @@ -1,25 +1,24 @@
> -{ lib, stdenv, fetchFromGitHub, fftw, gtk2, lv2, libsamplerate, libsndfile, pkg-config, zita-convolver }:
> +{ lib, stdenv, fetchgit, fftw, gtk2, lv2, libsamplerate, libsndfile, pkg-config, zita-convolver }:
>  
>  stdenv.mkDerivation rec {
>    pname = "ir.lv2";
> -  version = "1.2.4";
> +  version = "unstable-2018-06-21";

Thanks for the heads up!
