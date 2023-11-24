From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bloaty: 1.1 -> unstable-2023-11-06
Date: Fri, 24 Nov 2023 22:41:59 +0000
Message-ID: <268380.rc1404664690@nixpkgs.nixlore.dev>
In-Reply-To: <268380.patch.c20eff42cfbc@nixpkgs.nixlore.dev>
References: <268380@nixpkgs.nixlore.dev> <268380.patch.c20eff42cfbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268380#discussion_r1404664690
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/bloaty/default.nix b/pkgs/development/tools/bloaty/default.nix
> @@ -1,23 +1,55 @@
> -{ lib, stdenv, cmake, zlib, fetchFromGitHub }:
> +{ lib, stdenv, cmake, zlib, fetchFromGitHub, re2, abseil-cpp, protobuf, capstone, gtest, pkg-config, lit, llvmPackages_16 }:
>  
>  stdenv.mkDerivation rec {
> -  version = "1.1";
>    pname = "bloaty";
> +  version = "unstable-2023-11-06";

```suggestion
  version = "1.1-unstable-2023-11-06";
```

[New conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming)
