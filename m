From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Build Nim packages with lockfiles, remove nimPackages
Date: Fri, 02 Feb 2024 03:30:54 +0000
Message-ID: <268685.rc1475479461@nixpkgs.nixlore.dev>
In-Reply-To: <268685.rc1475154247@nixpkgs.nixlore.dev>
References: <268685@nixpkgs.nixlore.dev> <268685.rc1475154247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268685#discussion_r1475479461
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/nim.section.md b/doc/languages-frameworks/nim.section.md
> @@ -1,74 +1,38 @@
> [...]
>  The following example shows a Nim program that depends only on Nim libraries:
> -
>  ```nix
> -{ lib, nimPackages, fetchFromGitHub }:
> +{ lib, buildNimPackage, fetchFromGitHub }:
>  
> -nimPackages.buildNimPackage (finalAttrs: {
> +buildNimPackage { } (finalAttrs: {

Yeah it's wrong, but needs a new PR
