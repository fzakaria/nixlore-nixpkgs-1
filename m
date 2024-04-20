From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rnnoise: 2021-01-22 -> 0.2
Date: Sat, 20 Apr 2024 08:53:11 +0000
Message-ID: <305348.rc1573213799@nixpkgs.nixlore.dev>
In-Reply-To: <305348.patch.614eb0b602d1@nixpkgs.nixlore.dev>
References: <305348@nixpkgs.nixlore.dev> <305348.patch.614eb0b602d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305348#discussion_r1573213799
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rnnoise/default.nix b/pkgs/development/libraries/rnnoise/default.nix
> @@ -1,16 +1,27 @@
> -{ stdenv, lib, fetchFromGitHub, autoreconfHook }:
> +{ stdenv, lib, fetchFromGitHub, fetchurl, autoreconfHook }:
>  
>  stdenv.mkDerivation (rec {

All derivations have been moving to `stdenv.mkDerivation (finalAttrs: { …` & removing the recursion.
