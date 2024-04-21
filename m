From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rnnoise: 2021-01-22 -> 0.2
Date: Sun, 21 Apr 2024 05:51:58 +0000
Message-ID: <305348.rc1573626553@nixpkgs.nixlore.dev>
In-Reply-To: <305348.rc1573212135@nixpkgs.nixlore.dev>
References: <305348@nixpkgs.nixlore.dev> <305348.rc1573212135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305348#discussion_r1573626553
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

Your concern isn’t wrong tho… that a self-hosted server may go down. That is why I was suggesting using both mirrors. Rare scenarios can happen where they upgrade their GitLab instance & it’s down for an hour but the `media.*` is still online. In this scenario, there would be a fallback which could really help someone.

In the past when I was working in Elm almost exclusively, the whole community would panic every time MS GitHub went down since not only were folks not mirroring their packages, but the community only allowed publishing to a singular platform for some reason. Mirrors are a good thing if kept up to date :)
