From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {_cuda.extensions,pkgsCuda,pkgsForCudaArch}: init
Date: Thu, 17 Jul 2025 03:43:35 +0000
Message-ID: <406568.rc2212097965@nixpkgs.nixlore.dev>
In-Reply-To: <406568.patch.0ff3ee0540ec@nixpkgs.nixlore.dev>
References: <406568@nixpkgs.nixlore.dev> <406568.patch.0ff3ee0540ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406568#discussion_r2212097965
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -1,71 +1,207 @@
>  # CUDA {#cuda}
>  
> -CUDA-only packages are stored in the `cudaPackages` packages set. This set
> -includes the `cudatoolkit`, portions of the toolkit in separate derivations,
> -`cudnn`, `cutensor` and `nccl`.
> +Compute Unified Device Architecture (CUDA) is a parallel computing platform and application programming interface (API) model created by NVIDIA. It's commonly used to accelerate computationally intensive problems and has been widely adopted for High Performance Computing (HPC) and Machine Learning (ML) applications.

```suggestion
Compute Unified Device Architecture (CUDA) is a parallel computing platform and application programming interface (API) model created by NVIDIA. It's commonly used to accelerate computationally intensive problems and has been widely adopted for high-performance computing (HPC) and machine learning (ML) applications.
```

Capitalization is unnecessary here; “high-performance computing” and “machine learning” are generic terms, not proper nouns.

Reference:
https://academia.stackexchange.com/questions/109849/capitalising-terms-like-machine-learning-and-natural-language-processing

IRL examples:
https://en.wikipedia.org/wiki/High-performance_computing
https://cloud.google.com/discover/what-is-high-performance-computing
https://www.ibm.com/think/topics/hpc#:~:text=HPC%20is%20a%20technology%20that%20uses%20clusters,solve%20complex%20problems%20at%20extremely%20high%20speeds.
