From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {_cuda.extensions,pkgsCuda,pkgsForCudaArch}: init
Date: Tue, 17 Jun 2025 15:02:52 +0000
Message-ID: <406568.rc2152510644@nixpkgs.nixlore.dev>
In-Reply-To: <406568.rc2152481298@nixpkgs.nixlore.dev>
References: <406568@nixpkgs.nixlore.dev> <406568.rc2152481298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406568#discussion_r2152510644
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -1,69 +1,195 @@
> [...]
> +Compute Unified Device Architecture (CUDA) is a parallel computing platform and application programming interface (API) model created by NVIDIA. It's commonly used to accelerate computationally intensive problems and has been widely adopted for High Performance Computing (HPC) and Machine Learning (ML) applications.
>  
> -A package set is available for each CUDA version, so for example
> -`cudaPackages_11_6`. Within each set is a matching version of the above listed
> -packages. Additionally, other versions of the packages that are packaged and
> -compatible are available as well. For example, there can be a
> -`cudaPackages.cudnn_8_3` package.
> +Packages provided by NVIDIA which require CUDA are typically stored in CUDA package sets.

I personally don't know what NVIDIA considers to be part of the CUDA "platform" so I'd prefer to use the more broad "requires" here
