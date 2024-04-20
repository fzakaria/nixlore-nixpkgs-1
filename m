From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rnnoise: 2021-01-22 -> 0.2
Date: Sat, 20 Apr 2024 08:46:55 +0000
Message-ID: <305348.rc1573212135@nixpkgs.nixlore.dev>
In-Reply-To: <305348.patch.614eb0b602d1@nixpkgs.nixlore.dev>
References: <305348@nixpkgs.nixlore.dev> <305348.patch.614eb0b602d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305348#discussion_r1573212135
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rnnoise/default.nix b/pkgs/development/libraries/rnnoise/default.nix
> @@ -1,16 +1,27 @@
> [...]
> +{ stdenv, lib, fetchFromGitHub, fetchurl, autoreconfHook }:
>  
>  stdenv.mkDerivation (rec {
>    pname = "rnnoise";
> -  version = "2021-01-22";
> +  version = "0.2";
>  
>    src = fetchFromGitHub {

The primary repository is @ https://gitlab.xiph.org/xiph/rnnoise

We should either use the primary forge or support both as `fetchzip` has mirror support. See https://github.com/NixOS/nixpkgs/issues/304433#issuecomment-2058831784
