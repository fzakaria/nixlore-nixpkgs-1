From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add MLIR package to llvm 17
Date: Tue, 20 Feb 2024 17:02:50 +0000
Message-ID: <280572.rc1496182223@nixpkgs.nixlore.dev>
In-Reply-To: <280572.patch.262ed9bd9043@nixpkgs.nixlore.dev>
References: <280572@nixpkgs.nixlore.dev> <280572.patch.262ed9bd9043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280572#discussion_r1496182223
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/default.nix b/pkgs/development/compilers/llvm/17/default.nix
> @@ -358,6 +362,7 @@ in let
>      openmp = callPackage ./openmp {
>        inherit llvm_meta targetLlvm;
>      };
> +

Don't need this extra blank line :)
