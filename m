From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] argc: support cross-compilation
Date: Sun, 28 Apr 2024 09:40:21 +0000
Message-ID: <305729.rc1582071924@nixpkgs.nixlore.dev>
In-Reply-To: <305729.patch.c0eb246672df@nixpkgs.nixlore.dev>
References: <305729@nixpkgs.nixlore.dev> <305729.patch.c0eb246672df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305729#discussion_r1582071924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argc/package.nix b/pkgs/by-name/ar/argc/package.nix
> @@ -0,0 +1,64 @@
> +{
> +  lib,
> +  rustPlatform,
> +  stdenv, # Determin platforms.
> +  fetchFromGitHub,
> +  nixpkgsFun, # Re-evaluate Nixpkgs.
> +  argc, # Get native argc for shell completion generation during cross-compilation.

```suggestion
  stdenv,
  fetchFromGitHub,
  nixpkgsFun,
  argc,
```
This is all clear from the package definition in the rest of the file.
