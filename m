From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages: use CMake 3.9.2 when building clr
Date: Wed, 24 Apr 2024 13:58:55 +0000
Message-ID: <306375.c2075020123@nixpkgs.nixlore.dev>
In-Reply-To: <306375@nixpkgs.nixlore.dev>
References: <306375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306375#issuecomment-2075020123
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 306375` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- rocmPackages.llvm.flang
- rocmPackages.llvm.flang.doc
- rocmPackages.llvm.flang.info
- rocmPackages.llvm.flang.man
- rocmPackages.migraphx
- rocmPackages.mivisionx
- rocmPackages.mivisionx-cpu
- rocmPackages.mivisionx-hip
- rocmPackages_5.llvm.flang
- rocmPackages_5.llvm.flang.doc
- rocmPackages_5.llvm.flang.info
- rocmPackages_5.llvm.flang.man

  1 package failed to build:

- rocmPackages_5.rocprofiler

  82 packages built:

- blender-hip
- magma (magma-hip ,magma_2_7_2)
- magma.test (magma-hip.test ,magma_2_7_2.test)
- magma_2_6_2
- magma_2_6_2.test
- opensyclWithRocm
- python311Packages.torchWithRocm
- python311Packages.torchWithRocm.cxxdev
- python311Packages.torchWithRocm.dev
- python311Packages.torchWithRocm.dist
- python311Packages.torchWithRocm.lib
- python312Packages.torchWithRocm
- python312Packages.torchWithRocm.cxxdev
- python312Packages.torchWithRocm.dev
- python312Packages.torchWithRocm.dist
- python312Packages.torchWithRocm.lib
- rocmPackages.clr
- rocmPackages.clr.icd
- rocmPackages.composable_kernel
- rocmPackages.hipblas
- rocmPackages.hipcub
- rocmPackages.hipfft
- rocmPackages.hiprand
- rocmPackages.hipsolver
- rocmPackages.hipsparse
- rocmPackages.llvm.mlir
- rocmPackages.miopen
- rocmPackages.rccl
- rocmPackages.rocalution
- rocmPackages.rocblas
- rocmPackages.rocfft
- rocmPackages.rocmlir
- rocmPackages.rocmlir-rock
- rocmPackages.rocmlir.external
- rocmPackages.rocprim
- rocmPackages.rocprofiler
- rocmPackages.rocr-debug-agent
- rocmPackages.rocrand
- rocmPackages.rocsolver
- rocmPackages.rocsparse
- rocmPackages.rocthrust
- rocmPackages.roctracer
- rocmPackages.rocwmma
- rocmPackages.rpp (rocmPackages.rpp-hip)
- rocmPackages.rpp-cpu
- rocmPackages.rpp-opencl
- rocmPackages_5.clr
- rocmPackages_5.clr.icd
- rocmPackages_5.composable_kernel
- rocmPackages_5.hipblas
- rocmPackages_5.hipcub
- rocmPackages_5.hipfft
- rocmPackages_5.hiprand
- rocmPackages_5.hipsolver
- rocmPackages_5.hipsparse
- rocmPackages_5.llvm.mlir
- rocmPackages_5.migraphx
- rocmPackages_5.miopen (rocmPackages_5.miopen-hip)
- rocmPackages_5.miopen-opencl
- rocmPackages_5.miopengemm
- rocmPackages_5.miopengemm.doc
- rocmPackages_5.mivisionx (rocmPackages_5.mivisionx-hip)
- rocmPackages_5.mivisionx-cpu
- rocmPackages_5.mivisionx-opencl
- rocmPackages_5.rccl
- rocmPackages_5.rocalution
- rocmPackages_5.rocblas
- rocmPackages_5.rocfft
- rocmPackages_5.rocmlir
- rocmPackages_5.rocmlir-rock
- rocmPackages_5.rocmlir.external
- rocmPackages_5.rocprim
- rocmPackages_5.rocr-debug-agent
- rocmPackages_5.rocsolver
- rocmPackages_5.rocsparse
- rocmPackages_5.rocthrust
- rocmPackages_5.roctracer
- rocmPackages_5.rocwmma
- rocmPackages_5.rpp (rocmPackages_5.rpp-hip)
- rocmPackages_5.rpp-cpu
- rocmPackages_5.rpp-opencl
- zluda

I have some unknown issue with the `rocprofiler` being flaky locally, so this is as good as it gets. LGTM.
