From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rnnoise: 2021-01-22 -> 0.2
Date: Wed, 24 Apr 2024 15:28:16 +0000
Message-ID: <305348.rc1578088692@nixpkgs.nixlore.dev>
In-Reply-To: <305348.rc1573212135@nixpkgs.nixlore.dev>
References: <305348@nixpkgs.nixlore.dev> <305348.rc1573212135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305348#discussion_r1578088692
X-GitHub-Login: JohnRTitor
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

Valid point.

Instead of using `fetchurl.urls` to specify [two urls of zips](https://github.com/NixOS/nixpkgs/blob/915abb6b313d108e260c8701147ca34da00db5a3/pkgs/tools/networking/curl/default.nix#L56), is there room to use `fetchFromGitLab` and `fetchFromGitHub` in conjuction, somehow?

Sorry have been busy with work IRL lately.
