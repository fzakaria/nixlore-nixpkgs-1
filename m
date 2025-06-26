From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: fix CUDA build
Date: Thu, 26 Jun 2025 21:48:18 +0000
Message-ID: <419750.rc2170080726@nixpkgs.nixlore.dev>
In-Reply-To: <419750.rc2167974027@nixpkgs.nixlore.dev>
References: <419750@nixpkgs.nixlore.dev> <419750.rc2167974027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419750#discussion_r2170080726
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
> @@ -1,20 +1,24 @@
> [...]
> -  llvmPackages,
> -  cudaPackages,
> -  unittestCheckHook,
> -  jax,
> +  stdenv,
>    torch,
> -  nix-update-script,
> +  warp-lang, # Self-reference to this package for passthru.tests

https://github.com/NixOS/nixpkgs/pull/419750/files#r2170070177
