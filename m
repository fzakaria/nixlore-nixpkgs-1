From: "hugosenari" <hugosenari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Build Nim packages with lockfiles, remove nimPackages
Date: Thu, 01 Feb 2024 21:11:22 +0000
Message-ID: <268685.rc1475154247@nixpkgs.nixlore.dev>
In-Reply-To: <268685.patch.6a94e3c59961@nixpkgs.nixlore.dev>
References: <268685@nixpkgs.nixlore.dev> <268685.patch.6a94e3c59961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268685#discussion_r1475154247
X-GitHub-Login: hugosenari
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

Is too late to say that this may not be correct?
