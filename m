From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.CoreSymbolication: refactor, unstable-2018-04-08 -> unstable-2018-06-17
Date: Sat, 21 Oct 2023 13:00:14 +0000
Message-ID: <262363.rc1367725365@nixpkgs.nixlore.dev>
In-Reply-To: <262363.patch.47a731673c55@nixpkgs.nixlore.dev>
References: <262363@nixpkgs.nixlore.dev> <262363.patch.47a731673c55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262363#discussion_r1367725365
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/CoreSymbolication/default.nix b/pkgs/os-specific/darwin/CoreSymbolication/default.nix
> @@ -1,19 +1,23 @@
> -{ fetchFromGitHub, stdenv }:
> -
> -# Reverse engineered CoreSymbolication to make dtrace buildable
> +{ lib, fetchFromGitHub, stdenv }:
>  
>  stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation {
```
