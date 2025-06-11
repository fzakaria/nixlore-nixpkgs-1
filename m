From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [Backport release-25.05] cudaPackages: introduce and use cudaLib
Date: Wed, 11 Jun 2025 16:36:31 +0000
Message-ID: <411445.c2963490491@nixpkgs.nixlore.dev>
In-Reply-To: <411445@nixpkgs.nixlore.dev>
References: <411445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411445#issuecomment-2963490491
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411445`
Commit: `af0b7004b54d728b2ac9f21efdbce0e4ad634104`

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- nixpkgs-manual

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- nixpkgs-manual

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- cudaPackages.nccl-tests
- magma-cuda
- magma-cuda.test
- python312Packages.tiny-cuda-nn
- python313Packages.tiny-cuda-nn
- tiny-cuda-nn

  :x: 1 package failed to build:

- opensplatWithCuda

  :white_check_mark: 34 packages built:

- cudaPackages.nccl
- cudaPackages.nccl.dev
- cudaPackages.saxpy
- faissWithCuda
- faissWithCuda.dist
- gromacsCudaMpi
- gromacsCudaMpi.dev
- gromacsCudaMpi.man
- magma-cuda-static
- magma-cuda-static.test
- nixpkgs-manual
- ollama-cuda
- python312Packages.cupy
- python312Packages.cupy.dist
- python312Packages.jax-cuda12-pjrt
- python312Packages.jax-cuda12-plugin
- python312Packages.torch-bin
- python312Packages.torch-bin.dist
- python312Packages.torchWithCuda
- python312Packages.torchWithCuda.cxxdev
- python312Packages.torchWithCuda.dev
- python312Packages.torchWithCuda.dist
- python312Packages.torchWithCuda.lib
- python312Packages.torchaudio-bin
- python312Packages.torchaudio-bin.dist
- python312Packages.torchvision-bin
- python312Packages.torchvision-bin.dist
- python313Packages.jax-cuda12-pjrt
- python313Packages.jax-cuda12-plugin
- python313Packages.torchWithCuda
- python313Packages.torchWithCuda.cxxdev
- python313Packages.torchWithCuda.dev
- python313Packages.torchWithCuda.dist
- python313Packages.torchWithCuda.lib

---

Error logs: `x86_64-linux`

opensplatWithCuda
<pre>nvcc warning : Support for offline compilation for architectures prior to '<compute/sm/lto>_75' will be removed in a future release (Use -Wno-deprecated-gpu-targets to suppress warning).
/build/source/rasterizer/gsplat/bindings.cu(236): warning #177-D: variable "num_cov3d" was declared but never referenced
      const auto num_cov3d = num_points * 6;
                 ^

Remark: The warnings can be suppressed with "-diag-suppress <warning-number>"

/build/source/rasterizer/gsplat/bindings.cu(236): warning #177-D: variable "num_cov3d" was declared but never referenced
      const auto num_cov3d = num_points * 6;
                 ^

Remark: The warnings can be suppressed with "-diag-suppress <warning-number>"

/build/source/rasterizer/gsplat/bindings.cu(236): warning #177-D: variable "num_cov3d" was declared but never referenced
      const auto num_cov3d = num_points * 6;
                 ^

Remark: The warnings can be suppressed with "-diag-suppress <warning-number>"

ninja: build stopped: subcommand failed.</pre>
