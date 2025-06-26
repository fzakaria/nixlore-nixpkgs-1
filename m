From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: fix CUDA build
Date: Thu, 26 Jun 2025 02:28:21 +0000
Message-ID: <419750.rc2167974027@nixpkgs.nixlore.dev>
In-Reply-To: <419750.patch.e5d0d6ca5761@nixpkgs.nixlore.dev>
References: <419750@nixpkgs.nixlore.dev> <419750.patch.e5d0d6ca5761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419750#discussion_r2167974027
X-GitHub-Login: yzx9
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

```suggestion
```
