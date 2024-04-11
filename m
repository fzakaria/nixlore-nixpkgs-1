From: "SMFloris" <SMFloris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c3c: unstable-2021-07-30 -> 0.5.5
Date: Thu, 11 Apr 2024 06:04:16 +0000
Message-ID: <271534.rc1560474514@nixpkgs.nixlore.dev>
In-Reply-To: <271534.rc1559854615@nixpkgs.nixlore.dev>
References: <271534@nixpkgs.nixlore.dev> <271534.rc1559854615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271534#discussion_r1560474514
X-GitHub-Login: SMFloris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/c3c/default.nix b/pkgs/development/compilers/c3c/default.nix
> @@ -3,24 +3,33 @@
> [...]
> +, libffi
> +, xar
>  }:
>  
>  llvmPackages.stdenv.mkDerivation rec {
>    pname = "c3c";
> -  version = "unstable-2021-07-30";
> +  version = "0.5";

Yup, going to update it.
