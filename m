From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: fix build with CUDA 12.4
Date: Mon, 27 May 2024 01:36:16 +0000
Message-ID: <314711.c2132495568@nixpkgs.nixlore.dev>
In-Reply-To: <314711@nixpkgs.nixlore.dev>
References: <314711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314711#issuecomment-2132495568
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 314711 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "7.5" ]; }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- colmapWithCuda
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist
- truecrack-cuda

  2 packages failed to build:

- python311Packages.tensorflowWithCuda
- python311Packages.tensorflowWithCuda.dist

  19 packages built:

- cudaPackages.cuda_gdb (cudaPackages.cuda_gdb.bin)
- cudaPackages_11.cuda_gdb (cudaPackages_11.cuda_gdb.bin)
- gpu-burn
- librealsenseWithCuda
- librealsenseWithCuda.dev
- nvtopPackages.full
- nvtopPackages.nvidia
- opensplatWithCuda
- python311Packages.pycuda
- python311Packages.pycuda.dist
- python311Packages.pyrealsense2WithCuda
- python311Packages.pyrealsense2WithCuda.dev
- python312Packages.pycuda
- python312Packages.pycuda.dist
- python312Packages.pyrealsense2WithCuda
- python312Packages.pyrealsense2WithCuda.dev
- xgboostWithCuda
- xpraWithNvenc
- xpraWithNvenc.dist
