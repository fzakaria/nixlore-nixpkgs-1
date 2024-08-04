From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.cudnn_9_3: init at 9.3.0.75
Date: Sun, 04 Aug 2024 14:58:57 +0000
Message-ID: <331942.c2267572293@nixpkgs.nixlore.dev>
In-Reply-To: <331942@nixpkgs.nixlore.dev>
References: <331942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331942#issuecomment-2267572293
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 331942` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  93 packages marked as broken and skipped:

- cudaPackages.tensorrt
- cudaPackages.tensorrt.bin
- cudaPackages.tensorrt.dev
- cudaPackages.tensorrt.lib
- cudaPackages.tensorrt.python
- cudaPackages.tensorrt.sample
- cudaPackages.tensorrt.static
- cudaPackages.tensorrt_8_0
- cudaPackages.tensorrt_8_0.bin
- cudaPackages.tensorrt_8_0.dev
- cudaPackages.tensorrt_8_0.lib
- cudaPackages.tensorrt_8_0.python
- cudaPackages.tensorrt_8_0.sample
- cudaPackages.tensorrt_8_0.static
- cudaPackages.tensorrt_8_2
- cudaPackages.tensorrt_8_2.bin
- cudaPackages.tensorrt_8_2.dev
- cudaPackages.tensorrt_8_2.lib
- cudaPackages.tensorrt_8_2.python
- cudaPackages.tensorrt_8_2.sample
- cudaPackages.tensorrt_8_2.static
- cudaPackages.tensorrt_8_4
- cudaPackages.tensorrt_8_4.bin
- cudaPackages.tensorrt_8_4.dev
- cudaPackages.tensorrt_8_4.lib
- cudaPackages.tensorrt_8_4.python
- cudaPackages.tensorrt_8_4.sample
- cudaPackages.tensorrt_8_4.static
- cudaPackages.tensorrt_8_5
- cudaPackages.tensorrt_8_5.bin
- cudaPackages.tensorrt_8_5.dev
- cudaPackages.tensorrt_8_5.lib
- cudaPackages.tensorrt_8_5.python
- cudaPackages.tensorrt_8_5.sample
- cudaPackages.tensorrt_8_5.static
- cudaPackages.tensorrt_8_6
- cudaPackages.tensorrt_8_6.bin
- cudaPackages.tensorrt_8_6.dev
- cudaPackages.tensorrt_8_6.lib
- cudaPackages.tensorrt_8_6.python
- cudaPackages.tensorrt_8_6.sample
- cudaPackages.tensorrt_8_6.static
- cudaPackages_10.cudnn_9_3
- cudaPackages_10.cudnn_9_3.dev
- cudaPackages_10.cudnn_9_3.lib
- cudaPackages_10.cudnn_9_3.static
- cudaPackages_11.tensorrt
- cudaPackages_11.tensorrt.bin
- cudaPackages_11.tensorrt.dev
- cudaPackages_11.tensorrt.lib
- cudaPackages_11.tensorrt.python
- cudaPackages_11.tensorrt.sample
- cudaPackages_11.tensorrt.static
- cudaPackages_11.tensorrt_8_0
- cudaPackages_11.tensorrt_8_0.bin
- cudaPackages_11.tensorrt_8_0.dev
- cudaPackages_11.tensorrt_8_0.lib
- cudaPackages_11.tensorrt_8_0.python
- cudaPackages_11.tensorrt_8_0.sample
- cudaPackages_11.tensorrt_8_0.static
- cudaPackages_11.tensorrt_8_2
- cudaPackages_11.tensorrt_8_2.bin
- cudaPackages_11.tensorrt_8_2.dev
- cudaPackages_11.tensorrt_8_2.lib
- cudaPackages_11.tensorrt_8_2.python
- cudaPackages_11.tensorrt_8_2.sample
- cudaPackages_11.tensorrt_8_2.static
- cudaPackages_11.tensorrt_8_4
- cudaPackages_11.tensorrt_8_4.bin
- cudaPackages_11.tensorrt_8_4.dev
- cudaPackages_11.tensorrt_8_4.lib
- cudaPackages_11.tensorrt_8_4.python
- cudaPackages_11.tensorrt_8_4.sample
- cudaPackages_11.tensorrt_8_4.static
- cudaPackages_11.tensorrt_8_5
- cudaPackages_11.tensorrt_8_5.bin
- cudaPackages_11.tensorrt_8_5.dev
- cudaPackages_11.tensorrt_8_5.lib
- cudaPackages_11.tensorrt_8_5.python
- cudaPackages_11.tensorrt_8_5.sample
- cudaPackages_11.tensorrt_8_5.static
- cudaPackages_11.tensorrt_8_6
- cudaPackages_11.tensorrt_8_6.bin
- cudaPackages_11.tensorrt_8_6.dev
- cudaPackages_11.tensorrt_8_6.lib
- cudaPackages_11.tensorrt_8_6.python
- cudaPackages_11.tensorrt_8_6.sample
- cudaPackages_11.tensorrt_8_6.static
- katagoTensorRT
- python311Packages.tensorrt
- python311Packages.tensorrt.dist
- python312Packages.tensorrt
- python312Packages.tensorrt.dist

  24 packages failed to build:

- katagoWithCuda
- opensplatWithCuda
- python311Packages.cupy
- python311Packages.cupy.dist
- python311Packages.encodec
- python311Packages.encodec.dist
- python311Packages.torch-bin
- python311Packages.torch-bin.dist
- python311Packages.torchWithCuda
- python311Packages.torchWithCuda.cxxdev
- python311Packages.torchWithCuda.dev
- python311Packages.torchWithCuda.dist
- python311Packages.torchWithCuda.lib
- python311Packages.torchaudio-bin
- python311Packages.torchaudio-bin.dist
- python311Packages.torchvision-bin
- python311Packages.torchvision-bin.dist
- python312Packages.cupy
- python312Packages.cupy.dist
- python312Packages.torchWithCuda
- python312Packages.torchWithCuda.cxxdev
- python312Packages.torchWithCuda.dev
- python312Packages.torchWithCuda.dist
- python312Packages.torchWithCuda.lib

  12 packages built:

- cudaPackages.cudnn (cudaPackages.cudnn_9_3)
- cudaPackages.cudnn.dev (cudaPackages.cudnn_9_3.dev)
- cudaPackages.cudnn.lib (cudaPackages.cudnn_9_3.lib)
- cudaPackages.cudnn.static (cudaPackages.cudnn_9_3.static)
- cudaPackages_11.cudnn (cudaPackages_11.cudnn_9_3)
- cudaPackages_11.cudnn.dev (cudaPackages_11.cudnn_9_3.dev)
- cudaPackages_11.cudnn.lib (cudaPackages_11.cudnn_9_3.lib)
- cudaPackages_11.cudnn.static (cudaPackages_11.cudnn_9_3.static)
- python311Packages.jaxlibWithCuda
- python311Packages.jaxlibWithCuda.dist
- python312Packages.jaxlibWithCuda
- python312Packages.jaxlibWithCuda.dist
