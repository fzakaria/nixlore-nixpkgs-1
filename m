From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] rocmPackages: use compressed device binaries to save space
Date: Mon, 29 Apr 2024 08:08:00 +0000
Message-ID: <305920.c2082114138@nixpkgs.nixlore.dev>
In-Reply-To: <305920@nixpkgs.nixlore.dev>
References: <305920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305920#issuecomment-2082114138
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we add [590eabb](https://github.com/NixOS/nixpkgs/commit/590eabbd1545e40c81cdf81a69342e61c2e7884f) on top we are back at the 8 build failures we saw earlier.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- rocmPackages.llvm.flang
- rocmPackages.llvm.flang.doc
- rocmPackages.llvm.flang.info
- rocmPackages.llvm.flang.man
- rocmPackages.llvm.libclc
- rocmPackages.migraphx
- rocmPackages.mivisionx
- rocmPackages.mivisionx-cpu
- rocmPackages.mivisionx-hip
- rocmPackages.rdc
- rocmPackages.rdc.doc

  8 packages failed to build:

- rocmPackages.hipblas
- rocmPackages.hipsolver
- rocmPackages.miopen
- rocmPackages.rocalution
- rocmPackages.rocblas
- rocmPackages.rocprofiler
- rocmPackages.rocsolver
- zluda

  82 packages built:

- blender-hip
- rocmPackages.clang-ocl
- rocmPackages.clr
- rocmPackages.clr.icd
- rocmPackages.composable_kernel
- rocmPackages.half
- rocmPackages.hip-common
- rocmPackages.hipcc
- rocmPackages.hipcub
- rocmPackages.hipfft
- rocmPackages.hipfort
- rocmPackages.hipify
- rocmPackages.hiprand
- rocmPackages.hipsparse
- rocmPackages.hsa-amd-aqlprofile-bin
- rocmPackages.llvm.bintools
- rocmPackages.llvm.clang
- rocmPackages.llvm.clang-tools-extra
- rocmPackages.llvm.clang-tools-extra.doc
- rocmPackages.llvm.clang-tools-extra.info
- rocmPackages.llvm.clang-tools-extra.man
- rocmPackages.llvm.clang-unwrapped
- rocmPackages.llvm.clang-unwrapped.doc
- rocmPackages.llvm.clang-unwrapped.info
- rocmPackages.llvm.clang-unwrapped.man
- rocmPackages.llvm.compiler-rt
- rocmPackages.llvm.libc
- rocmPackages.llvm.libc.doc
- rocmPackages.llvm.libcxx
- rocmPackages.llvm.libcxx.doc
- rocmPackages.llvm.libcxxabi
- rocmPackages.llvm.libunwind
- rocmPackages.llvm.libunwind.doc
- rocmPackages.llvm.lld
- rocmPackages.llvm.lld.doc
- rocmPackages.llvm.lldb
- rocmPackages.llvm.lldb.doc
- rocmPackages.llvm.lldb.info
- rocmPackages.llvm.lldb.man
- rocmPackages.llvm.llvm
- rocmPackages.llvm.llvm.doc
- rocmPackages.llvm.llvm.info
- rocmPackages.llvm.llvm.man
- rocmPackages.llvm.mlir
- rocmPackages.llvm.openmp
- rocmPackages.llvm.openmp.doc
- rocmPackages.llvm.openmp.info
- rocmPackages.llvm.openmp.man
- rocmPackages.llvm.polly
- rocmPackages.llvm.polly.doc
- rocmPackages.llvm.polly.info
- rocmPackages.llvm.polly.man
- rocmPackages.llvm.pstl
- rocmPackages.llvm.rocmClangStdenv
- rocmPackages.rccl
- rocmPackages.rocdbgapi
- rocmPackages.rocdbgapi.doc
- rocmPackages.rocfft
- rocmPackages.rocgdb
- rocmPackages.rocm-cmake
- rocmPackages.rocm-comgr
- rocmPackages.rocm-core
- rocmPackages.rocm-device-libs
- rocmPackages.rocm-runtime
- rocmPackages.rocm-smi
- rocmPackages.rocm-thunk
- rocmPackages.rocminfo
- rocmPackages.rocmlir
- rocmPackages.rocmlir-rock
- rocmPackages.rocmlir.external</
- rocmPackages.rocprim
- rocmPackages.rocr-debug-agent
- rocmPackages.rocrand
- rocmPackages.rocsparse
- rocmPackages.rocthrust
- rocmPackages.roctracer
- rocmPackages.rocwmma
- rocmPackages.rpp (rocmPackages.rpp-hip)
- rocmPackages.rpp-cpu
- rocmPackages.rpp-opencl
- rocmPackages.tensile
- rocmPackages.tensile.dist
