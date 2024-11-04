From: "Red54" <Red54@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ndppd: 0.2.5 -> 0.2.5.43
Date: Mon, 04 Nov 2024 02:06:34 +0000
Message-ID: <352258.rc1827126685@nixpkgs.nixlore.dev>
In-Reply-To: <352258.rc1826950863@nixpkgs.nixlore.dev>
References: <352258@nixpkgs.nixlore.dev> <352258.rc1826950863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352258#discussion_r1827126685
X-GitHub-Login: Red54
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ndppd/default.nix b/pkgs/applications/networking/ndppd/default.nix
> @@ -1,24 +1,21 @@
> -{ lib, stdenv, fetchFromGitHub, gzip, nixosTests }:
> +{ lib, stdenv, fetchurl, nixosTests }:
>  
>  stdenv.mkDerivation rec {
>    pname = "ndppd";
> -  version = "0.2.5";
> +  version = "0.2.5.43";

Has the 0.2.5-unstable-2023-12-11 you mentioned been verified? Can it be considered officially released?
