From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: fix CUDA build
Date: Thu, 26 Jun 2025 02:18:45 +0000
Message-ID: <419750.rc2167956313@nixpkgs.nixlore.dev>
In-Reply-To: <419750.patch.e5d0d6ca5761@nixpkgs.nixlore.dev>
References: <419750@nixpkgs.nixlore.dev> <419750.patch.e5d0d6ca5761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419750#discussion_r2167956313
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
> @@ -25,63 +29,69 @@
>    # Build Warp with MathDx support (requires CUDA support)
>    # Most linear-algebra tile operations like tile_cholesky(), tile_fft(),
>    # and tile_matmul() require Warp to be built with the MathDx library.
> -  libmathdxSupport ? cudaSupport && stdenv.hostPlatform.isLinux,
> -}:
> -
> +  # libmathdxSupport ? cudaSupport && stdenv.hostPlatform.isLinux,

```suggestion
```
