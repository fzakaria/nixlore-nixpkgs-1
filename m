From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cakelisp: 0.1.0 -> 0.3.0-unstable-2023-12-18
Date: Sat, 03 Feb 2024 04:00:25 +0000
Message-ID: <285917.rc1476934389@nixpkgs.nixlore.dev>
In-Reply-To: <285917.patch.803a0617a732@nixpkgs.nixlore.dev>
References: <285917@nixpkgs.nixlore.dev> <285917.patch.803a0617a732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285917#discussion_r1476934389
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cakelisp/default.nix b/pkgs/development/compilers/cakelisp/default.nix
> @@ -1,13 +1,14 @@
> -{ lib, stdenv, fetchgit, gcc }:
> +{ lib, stdenv, fetchgit, fetchpatch, gcc, unstableGitUpdater }:
>  
>  stdenv.mkDerivation rec {
>    pname = "cakelisp";
> -  version = "0.1.0";
> +  # using unstable as it's the only version that builds against gcc-13
> +  version = "unstable-2023-12-18";

```suggestion
  version = "0.3.0-unstable-2023-12-18";
```
