From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cudnn_8_9: 8.9.1.23 -> 8.9.6.50
Date: Fri, 01 Dec 2023 03:39:19 +0000
Message-ID: <271201.c1835404696@nixpkgs.nixlore.dev>
In-Reply-To: <271201@nixpkgs.nixlore.dev>
References: <271201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271201#issuecomment-1835404696
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 271201 --extra-nixpkgs-config '{
      allowUnfree = true;
      allowBroken = false;
      cudaSupport = true;
      cudaCapabilities = [ "8.9" ];
    }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python310Packages.theanoWithCuda
- python310Packages.theanoWithCuda.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist

  8 packages failed to build:

- cudaPackages.tensorrt_8_5_1
- cudaPackages.tensorrt_8_5_1.dev
- cudaPackages.tensorrt_8_5_2
- cudaPackages.tensorrt_8_5_2.dev
- cudaPackages.tensorrt_8_6_0
- cudaPackages.tensorrt_8_6_0.dev
- python311Packages.tensorrt
- python311Packages.tensorrt.dist

  23 packages built:

- cudaPackages.cudnn (cudaPackages.cudnn.dev ,cudaPackages.cudnn.lib ,cudaPackages.cudnn.static ,cudaPackages.cudnn_8_9 ,cudaPackages.cudnn_8_9.dev ,cudaPackages.cudnn_8_9.lib ,cudaPackages.cudnn_8_9.static)
- cudaPackages.tensorrt (cudaPackages.tensorrt_8_5_3)
- cudaPackages.tensorrt.dev (cudaPackages.tensorrt_8_5_3.dev)
- katagoTensorRT
- katagoWithCuda
- python310Packages.cupy
- python310Packages.cupy.dist
- python310Packages.jaxlibWithCuda
- python310Packages.jaxlibWithCuda.dist
- python310Packages.tensorrt
- python310Packages.tensorrt.dist
- python310Packages.torchWithCuda
- python310Packages.torchWithCuda.dev
- python310Packages.torchWithCuda.dist
- python310Packages.torchWithCuda.lib
- python311Packages.cupy
- python311Packages.cupy.dist
- python311Packages.jaxlibWithCuda
- python311Packages.jaxlibWithCuda.dist
- python311Packages.torchWithCuda
- python311Packages.torchWithCuda.dev
- python311Packages.torchWithCuda.dist
- python311Packages.torchWithCuda.lib
