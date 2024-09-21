From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourceHighlight: fix tests with llvm
Date: Sat, 21 Sep 2024 01:18:32 +0000
Message-ID: <329993.rc1769380383@nixpkgs.nixlore.dev>
In-Reply-To: <329993.patch.3fdf8a8f68b9@nixpkgs.nixlore.dev>
References: <329993@nixpkgs.nixlore.dev> <329993.patch.3fdf8a8f68b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329993#discussion_r1769380383
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/source-highlight/default.nix b/pkgs/tools/text/source-highlight/default.nix
> @@ -1,6 +1,6 @@
> -{ lib, stdenv, fetchpatch, fetchurl, boost, updateAutotoolsGnuConfigScriptsHook }:
> +{ lib, stdenv, fetchpatch, fetchurl, boost, updateAutotoolsGnuConfigScriptsHook, llvmPackages }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (rec {

```suggestion
stdenv.mkDerivation (rec {
```

Redundant parenthesis?
