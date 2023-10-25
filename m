From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breakpad: unstable-3b3469e -> 2023.01.27
Date: Wed, 25 Oct 2023 22:32:55 +0000
Message-ID: <263284.rc1372386936@nixpkgs.nixlore.dev>
In-Reply-To: <263284.patch.ffa18023e090@nixpkgs.nixlore.dev>
References: <263284@nixpkgs.nixlore.dev> <263284.patch.ffa18023e090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263284#discussion_r1372386936
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/breakpad/default.nix b/pkgs/development/misc/breakpad/default.nix
> @@ -1,35 +1,32 @@
> [...]
> +{ lib, stdenv, fetchgit, zlib }:
>  let
>    lss = fetchgit {
>      url = "https://chromium.googlesource.com/linux-syscall-support";
> -    rev = "d9ad2969b369a9f1c455fef92d04c7628f7f9eb8";
> -    sha256 = "952dv+ZE1ge/WF5RyHmEqht+AofoRHKAeFmGasVF9BA=";
> +    rev = "v2022.10.12";
> +    sha256 = "sha256-rF10v5oH4u9i9vnmFCVVl2Ew3h+QTiOsW64HeB0nRQU=";

```suggestion
    hash = "sha256-rF10v5oH4u9i9vnmFCVVl2Ew3h+QTiOsW64HeB0nRQU=";
```
