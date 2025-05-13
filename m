From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Tue, 13 May 2025 21:39:27 +0000
Message-ID: <406531.rc2087674342@nixpkgs.nixlore.dev>
In-Reply-To: <406531.patch.688e14d21a38@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev> <406531.patch.688e14d21a38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#discussion_r2087674342
X-GitHub-Login: SomeoneSerge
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
> +1. Update `nvccCompatibilities` in `pkgs/development/cuda-modules/lib/data.nix` to include the newest release of NVCC, as well as any newly supported host compilers.

Here, otoh, I wonder if singular would be less error-prone when typing
