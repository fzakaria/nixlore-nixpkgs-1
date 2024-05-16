From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocm{5,6}: use elfutils instead of abandoned libelf
Date: Thu, 16 May 2024 09:39:48 +0000
Message-ID: <311442.c2114708563@nixpkgs.nixlore.dev>
In-Reply-To: <311442@nixpkgs.nixlore.dev>
References: <311442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311442#issuecomment-2114708563
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 311442` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  26 packages marked as broken and skipped:

- rocmPackages.llvm.flang
- rocmPackages.llvm.flang.doc
- rocmPackages.llvm.flang.info
- rocmPackages.llvm.flang.man
- rocmPackages.migraphx
- rocmPackages.mivisionx
- rocmPackages.mivisionx-cpu
- rocmPackages.mivisionx-hip
- rocmPackages.rdc
- rocmPackages.rdc.doc
- rocmPackages_5.llvm.flang
- rocmPackages_5.llvm.flang.doc
- rocmPackages_5.llvm.flang.info
- rocmPackages_5.llvm.flang.man
- rocmPackages_5.rdc
- rocmPackages_5.rdc.doc
- rocmPackages_6.llvm.flang
- rocmPackages_6.llvm.flang.doc
- rocmPackages_6.llvm.flang.info
- rocmPackages_6.llvm.flang.man
- rocmPackages_6.migraphx
- rocmPackages_6.mivisionx
- rocmPackages_6.mivisionx-cpu
- rocmPackages_6.mivisionx-hip
- rocmPackages_6.rdc
- rocmPackages_6.rdc.doc

  14 packages failed to build:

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
- rocmPackages_5.mivisionx (rocmPackages_5.mivisionx-hip)
- rocmPackages_5.mivisionx-cpu
- rocmPackages_5.mivisionx-opencl
- rocmPackages_5.rocprofiler

  89 packages built:

- blender-hip
- magma (magma-hip ,magma_2_7_2)
- magma.test (magma-hip.test ,magma_2_7_2.test)
- magma_2_6_2
- magma_2_6_2.test
- opensyclWithRocm
- rocmPackages.clr (rocmPackages_6.clr)
- rocmPackages.clr.icd (rocmPackages_6.clr.icd)
- rocmPackages.composable_kernel (rocmPackages_6.composable_kernel)
- rocmPackages.hipblas (rocmPackages_6.hipblas)
- rocmPackages.hipcub (rocmPackages_6.hipcub)
- rocmPackages.hipfft (rocmPackages_6.hipfft)
- rocmPackages.hiprand (rocmPackages_6.hiprand)
- rocmPackages.hipsolver (rocmPackages_6.hipsolver)
- rocmPackages.hipsparse (rocmPackages_6.hipsparse)
- rocmPackages.llvm.mlir (rocmPackages_6.llvm.mlir)
- rocmPackages.llvm.openmp (rocmPackages_6.llvm.openmp)
- rocmPackages.llvm.openmp.doc (rocmPackages_6.llvm.openmp.doc)
- rocmPackages.llvm.openmp.info (rocmPackages_6.llvm.openmp.info)
- rocmPackages.llvm.openmp.man (rocmPackages_6.llvm.openmp.man)
- rocmPackages.miopen (rocmPackages.miopen-hip ,rocmPackages_6.miopen ,rocmPackages_6.miopen-hip)
- rocmPackages.rccl (rocmPackages_6.rccl)
- rocmPackages.rocalution (rocmPackages_6.rocalution)
- rocmPackages.rocblas (rocmPackages_6.rocblas)
- rocmPackages.rocdbgapi (rocmPackages_6.rocdbgapi)
- rocmPackages.rocdbgapi.doc (rocmPackages_6.rocdbgapi.doc)
- rocmPackages.rocfft (rocmPackages_6.rocfft)
- rocmPackages.rocm-runtime (rocmPackages_6.rocm-runtime)
- rocmPackages.rocminfo (rocmPackages_6.rocminfo)
- rocmPackages.rocmlir (rocmPackages_6.rocmlir)
- rocmPackages.rocmlir-rock (rocmPackages_6.rocmlir-rock)
- rocmPackages.rocmlir.external (rocmPackages_6.rocmlir.external)
- rocmPackages.rocprim (rocmPackages_6.rocprim)
- rocmPackages.rocprofiler (rocmPackages_6.rocprofiler)
- rocmPackages.rocr-debug-agent (rocmPackages_6.rocr-debug-agent)
- rocmPackages.rocrand (rocmPackages_6.rocrand)
- rocmPackages.rocsolver (rocmPackages_6.rocsolver)
- rocmPackages.rocsparse (rocmPackages_6.rocsparse)
- rocmPackages.rocthrust (rocmPackages_6.rocthrust)
- rocmPackages.roctracer (rocmPackages_6.roctracer)
- rocmPackages.rocwmma (rocmPackages_6.rocwmma)
- rocmPackages.rpp (rocmPackages.rpp-hip ,rocmPackages_6.rpp ,rocmPackages_6.rpp-hip)
- rocmPackages.rpp-cpu (rocmPackages_6.rpp-cpu)
- rocmPackages.rpp-opencl (rocmPackages_6.rpp-opencl)
- rocmPackages.tensile (rocmPackages_6.tensile)
- rocmPackages.tensile.dist (rocmPackages_6.tensile.dist)
- rocmPackages_5.clr
- rocmPackages_5.clr.icd
- rocmPackages_5.composable_kernel
- rocmPackages_5.hipblas
- rocmPackages_5.hipcub
- rocmPackages_5.hipfft
- rocmPackages_5.hiprand (rocmPackages_5.rocrand)
- rocmPackages_5.hipsolver
- rocmPackages_5.hipsparse
- rocmPackages_5.llvm.mlir
- rocmPackages_5.llvm.openmp
- rocmPackages_5.llvm.openmp.doc
- rocmPackages_5.llvm.openmp.info
- rocmPackages_5.llvm.openmp.man
- rocmPackages_5.migraphx
- rocmPackages_5.miopen (rocmPackages_5.miopen-hip)
- rocmPackages_5.miopen-opencl
- rocmPackages_5.miopengemm
- rocmPackages_5.miopengemm.doc
- rocmPackages_5.rccl
- rocmPackages_5.rocalution
- rocmPackages_5.rocblas
- rocmPackages_5.rocdbgapi
- rocmPackages_5.rocdbgapi.doc
- rocmPackages_5.rocfft
- rocmPackages_5.rocm-runtime
- rocmPackages_5.rocminfo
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
- rocmPackages_5.tensile
- rocmPackages_5.tensile.dist
- zluda

Those failures seem to be unrelated, since hydra also fails to build those same packages right now.
