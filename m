From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [Backport release-25.05] cudaPackages: introduce and use cudaLib
Date: Wed, 11 Jun 2025 17:18:19 +0000
Message-ID: <411445.rc2140708680@nixpkgs.nixlore.dev>
In-Reply-To: <411445.rc2140664133@nixpkgs.nixlore.dev>
References: <411445@nixpkgs.nixlore.dev> <411445.rc2140664133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411445#discussion_r2140708680
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -115,8 +115,8 @@ All new projects should use the CUDA redistributables available in [`cudaPackage
>  
>  ### Updating supported compilers and GPUs {#updating-supported-compilers-and-gpus}
>  
> -1. Update `nvcc-compatibilities.nix` in `pkgs/development/cuda-modules/` to include the newest release of NVCC, as well as any newly supported host compilers.
> -2. Update `gpus.nix` in `pkgs/development/cuda-modules/` to include any new GPUs supported by the new release of CUDA.
> +1. Update `nvccCompatibilities` in `pkgs/development/cuda-modules/_cuda/data/nvcc.nix` to include the newest release of NVCC, as well as any newly supported host compilers.

Oof, it's actually incorrect on `master`. I'll make a PR to fix up the docs on `master` and then cherry-pick it here.
