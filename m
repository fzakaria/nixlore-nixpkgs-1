From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {_cuda.extensions,pkgsCuda,pkgsForCudaArch}: init
Date: Tue, 10 Jun 2025 20:04:28 +0000
Message-ID: <406568.rc2138679937@nixpkgs.nixlore.dev>
In-Reply-To: <406568.rc2137633991@nixpkgs.nixlore.dev>
References: <406568@nixpkgs.nixlore.dev> <406568.rc2137633991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406568#discussion_r2138679937
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2716,6 +2716,8 @@ with pkgs;
>    # Top-level fix-point used in `cudaPackages`' internals
>    _cuda = import ../development/cuda-modules/_cuda;
>  
> +  cudaPackagesExtensions = [ ];

Good point -- I've moved it to `_cuda.extensions` per our call my morning.
