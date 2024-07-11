From: "StridBot" <StridBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_5.llvm: python 3.12 fix
Date: Thu, 11 Jul 2024 11:05:25 +0000
Message-ID: <326124.c2222644085@nixpkgs.nixlore.dev>
In-Reply-To: <326124@nixpkgs.nixlore.dev>
References: <326124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326124#issuecomment-2222644085
X-GitHub-Login: StridBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 326124` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  27 packages marked as broken and skipped:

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
- rocmPackages.mivisionx
- rocmPackages.mivisionx-cpu
- rocmPackages.mivisionx-hip
- rocmPackages_5.llvm.flang
- rocmPackages_5.llvm.flang.doc
- rocmPackages_5.llvm.flang.info
- rocmPackages_5.llvm.flang.man
- rocmPackages_5.llvm.libclc
- rocmPackages_5.mivisionx
- rocmPackages_5.mivisionx-cpu
- rocmPackages_5.mivisionx-hip
- rocmPackages_5.mivisionx-opencl
- rocmPackages_5.rdc
- rocmPackages_5.rdc.doc
- rocmPackages_6.mivisionx
- rocmPackages_6.mivisionx-cpu
- rocmPackages_6.mivisionx-hip

  1 package failed to build:

- rocmPackages_5.rocprofiler

  94 packages built:

- magma (magma-hip ,magma_2_7_2)
- magma.test (magma-hip.test ,magma_2_7_2.test)
- magma_2_6_2
- magma_2_6_2.test
- opensyclWithRocm
- rocmPackages_5.clang-ocl
- rocmPackages_5.clr
- rocmPackages_5.clr.icd
- rocmPackages_5.composable_kernel
- rocmPackages_5.half
- rocmPackages_5.hip-common
- rocmPackages_5.hipblas
- rocmPackages_5.hipcc
- rocmPackages_5.hipcub
- rocmPackages_5.hipfft
- rocmPackages_5.hipfort
- rocmPackages_5.hipify
- rocmPackages_5.hiprand (rocmPackages_5.rocrand)
- rocmPackages_5.hipsolver
- rocmPackages_5.hipsparse
- rocmPackages_5.hsa-amd-aqlprofile-bin
- rocmPackages_5.llvm.bintools
- rocmPackages_5.llvm.clang
- rocmPackages_5.llvm.clang-tools-extra
- rocmPackages_5.llvm.clang-tools-extra.doc
- rocmPackages_5.llvm.clang-tools-extra.info
- rocmPackages_5.llvm.clang-tools-extra.man
- rocmPackages_5.llvm.clang-unwrapped
- rocmPackages_5.llvm.clang-unwrapped.doc
- rocmPackages_5.llvm.clang-unwrapped.info
- rocmPackages_5.llvm.clang-unwrapped.man
- rocmPackages_5.llvm.compiler-rt
- rocmPackages_5.llvm.libc
- rocmPackages_5.llvm.libc.doc
- rocmPackages_5.llvm.libcxx
- rocmPackages_5.llvm.libcxx.doc
- rocmPackages_5.llvm.libcxxabi
- rocmPackages_5.llvm.libunwind
- rocmPackages_5.llvm.libunwind.doc
- rocmPackages_5.llvm.lld
- rocmPackages_5.llvm.lld.doc
- rocmPackages_5.llvm.lldb
- rocmPackages_5.llvm.lldb.doc
- rocmPackages_5.llvm.lldb.info
- rocmPackages_5.llvm.lldb.man
- rocmPackages_5.llvm.llvm
- rocmPackages_5.llvm.llvm.doc
- rocmPackages_5.llvm.llvm.info
- rocmPackages_5.llvm.llvm.man
- rocmPackages_5.llvm.mlir
- rocmPackages_5.llvm.openmp
- rocmPackages_5.llvm.openmp.doc
- rocmPackages_5.llvm.openmp.info
- rocmPackages_5.llvm.openmp.man
- rocmPackages_5.llvm.polly
- rocmPackages_5.llvm.polly.doc
- rocmPackages_5.llvm.polly.info
- rocmPackages_5.llvm.polly.man
- rocmPackages_5.llvm.pstl
- rocmPackages_5.llvm.rocmClangStdenv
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
- rocmPackages_5.rocm-cmake
- rocmPackages_5.rocm-comgr
- rocmPackages_5.rocm-core
- rocmPackages_5.rocm-device-libs
- rocmPackages_5.rocm-runtime
- rocmPackages_5.rocm-smi
- rocmPackages_5.rocm-thunk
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

Logs:
- https://stridbot.strid.ninja/nixpkgs-review/326124/stderr
- https://stridbot.strid.ninja/nixpkgs-review/326124/stdin
