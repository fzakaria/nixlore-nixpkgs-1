From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c3c: add version check
Date: Sat, 01 Jun 2024 02:27:11 +0000
Message-ID: <304409.rc1623097253@nixpkgs.nixlore.dev>
In-Reply-To: <304409.patch.3760be881c18@nixpkgs.nixlore.dev>
References: <304409@nixpkgs.nixlore.dev> <304409.patch.3760be881c18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304409#discussion_r1623097253
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/c3c/default.nix b/pkgs/development/compilers/c3c/default.nix
> @@ -3,6 +3,8 @@
>  , fetchFromGitHub
>  , cmake
>  , python3
> +, testers
> +, c3c
>  }:
>  
>  llvmPackages.stdenv.mkDerivation rec {

```suggestion
llvmPackages.stdenv.mkDerivation (finalAttrs: {
```
