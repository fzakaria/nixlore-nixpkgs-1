From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.llvm: add setuptools
Date: Wed, 10 Jul 2024 13:13:03 +0000
Message-ID: <325909.c2220478621@nixpkgs.nixlore.dev>
In-Reply-To: <325909@nixpkgs.nixlore.dev>
References: <325909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325909#issuecomment-2220478621
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the profiler one was just a timeout during the mass rebuild.

Result of `nixpkgs-review pr 325909` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages marked as broken and skipped:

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
- rocmPackages_6.llvm.flang
- rocmPackages_6.llvm.flang.doc
- rocmPackages_6.llvm.flang.info
- rocmPackages_6.llvm.flang.man
- rocmPackages_6.llvm.libclc
- rocmPackages_6.migraphx
- rocmPackages_6.mivisionx
- rocmPackages_6.mivisionx-cpu
- rocmPackages_6.mivisionx-hip
- rocmPackages_6.rdc
- rocmPackages_6.rdc.doc

  5 packages failed to build:

- rocmPackages.miopen (rocmPackages.miopen-hip ,rocmPackages_6.miopen ,rocmPackages_6.miopen-hip)
- rocmPackages.rocmlir (rocmPackages_6.rocmlir)
- rocmPackages.rocmlir-rock (rocmPackages_6.rocmlir-rock)
- rocmPackages.rocmlir.external (rocmPackages_6.rocmlir.external)
- zluda

  86 packages built:

- blender-hip
- ollama-rocm
- rocmPackages.clang-ocl (rocmPackages_6.clang-ocl)
- rocmPackages.clr (rocmPackages_6.clr)
- rocmPackages.clr.icd (rocmPackages_6.clr.icd)
- rocmPackages.composable_kernel (rocmPackages_6.composable_kernel)
- rocmPackages.half (rocmPackages_6.half)
- rocmPackages.hip-common (rocmPackages_6.hip-common)
- rocmPackages.hipblas (rocmPackages_6.hipblas)
- rocmPackages.hipcc (rocmPackages_6.hipcc)
- rocmPackages.hipcub (rocmPackages_6.hipcub)
- rocmPackages.hipfft (rocmPackages_6.hipfft)
- rocmPackages.hipfort (rocmPackages_6.hipfort)
- rocmPackages.hipify (rocmPackages_6.hipify)
- rocmPackages.hiprand (rocmPackages_6.hiprand)
- rocmPackages.hipsolver (rocmPackages_6.hipsolver)
- rocmPackages.hipsparse (rocmPackages_6.hipsparse)
- rocmPackages.hsa-amd-aqlprofile-bin (rocmPackages_6.hsa-amd-aqlprofile-bin)
- rocmPackages.llvm.bintools (rocmPackages_6.llvm.bintools)
- rocmPackages.llvm.clang (rocmPackages_6.llvm.clang)
- rocmPackages.llvm.clang-tools-extra (rocmPackages_6.llvm.clang-tools-extra)
- rocmPackages.llvm.clang-tools-extra.doc (rocmPackages_6.llvm.clang-tools-extra.doc)
- rocmPackages.llvm.clang-tools-extra.info (rocmPackages_6.llvm.clang-tools-extra.info)
- rocmPackages.llvm.clang-tools-extra.man (rocmPackages_6.llvm.clang-tools-extra.man)
- rocmPackages.llvm.clang-unwrapped (rocmPackages_6.llvm.clang-unwrapped)
- rocmPackages.llvm.clang-unwrapped.doc (rocmPackages_6.llvm.clang-unwrapped.doc)
- rocmPackages.llvm.clang-unwrapped.info (rocmPackages_6.llvm.clang-unwrapped.info)
- rocmPackages.llvm.clang-unwrapped.man (rocmPackages_6.llvm.clang-unwrapped.man)
- rocmPackages.llvm.compiler-rt (rocmPackages_6.llvm.compiler-rt)
- rocmPackages.llvm.libc (rocmPackages_6.llvm.libc)
- rocmPackages.llvm.libc.doc (rocmPackages_6.llvm.libc.doc)
- rocmPackages.llvm.libcxx (rocmPackages_6.llvm.libcxx)
- rocmPackages.llvm.libcxx.doc (rocmPackages_6.llvm.libcxx.doc)
- rocmPackages.llvm.libcxxabi (rocmPackages_6.llvm.libcxxabi)
- rocmPackages.llvm.libunwind (rocmPackages_6.llvm.libunwind)
- rocmPackages.llvm.libunwind.doc (rocmPackages_6.llvm.libunwind.doc)
- rocmPackages.llvm.lld (rocmPackages_6.llvm.lld)
- rocmPackages.llvm.lld.doc (rocmPackages_6.llvm.lld.doc)
- rocmPackages.llvm.lldb (rocmPackages_6.llvm.lldb)
- rocmPackages.llvm.lldb.doc (rocmPackages_6.llvm.lldb.doc)
- rocmPackages.llvm.lldb.info (rocmPackages_6.llvm.lldb.info)
- rocmPackages.llvm.lldb.man (rocmPackages_6.llvm.lldb.man)
- rocmPackages.llvm.llvm (rocmPackages_6.llvm.llvm)
- rocmPackages.llvm.llvm.doc (rocmPackages_6.llvm.llvm.doc)
- rocmPackages.llvm.llvm.info (rocmPackages_6.llvm.llvm.info)
- rocmPackages.llvm.llvm.man (rocmPackages_6.llvm.llvm.man)
- rocmPackages.llvm.mlir (rocmPackages_6.llvm.mlir)
- rocmPackages.llvm.openmp (rocmPackages_6.llvm.openmp)
- rocmPackages.llvm.openmp.doc (rocmPackages_6.llvm.openmp.doc)
- rocmPackages.llvm.openmp.info (rocmPackages_6.llvm.openmp.info)
- rocmPackages.llvm.openmp.man (rocmPackages_6.llvm.openmp.man)
- rocmPackages.llvm.polly (rocmPackages_6.llvm.polly)
- rocmPackages.llvm.polly.doc (rocmPackages_6.llvm.polly.doc)
- rocmPackages.llvm.polly.info (rocmPackages_6.llvm.polly.info)
- rocmPackages.llvm.polly.man (rocmPackages_6.llvm.polly.man)
- rocmPackages.llvm.pstl (rocmPackages_6.llvm.pstl)
- rocmPackages.llvm.rocmClangStdenv (rocmPackages_6.llvm.rocmClangStdenv)
- rocmPackages.rccl (rocmPackages_6.rccl)
- rocmPackages.rocalution (rocmPackages_6.rocalution)
- rocmPackages.rocblas (rocmPackages_6.rocblas)
- rocmPackages.rocdbgapi (rocmPackages_6.rocdbgapi)
- rocmPackages.rocdbgapi.doc (rocmPackages_6.rocdbgapi.doc)
- rocmPackages.rocfft (rocmPackages_6.rocfft)
- rocmPackages.rocgdb (rocmPackages_6.rocgdb)
- rocmPackages.rocm-cmake (rocmPackages_6.rocm-cmake)
- rocmPackages.rocm-comgr (rocmPackages_6.rocm-comgr)
- rocmPackages.rocm-core (rocmPackages_6.rocm-core)
- rocmPackages.rocm-device-libs (rocmPackages_6.rocm-device-libs)
- rocmPackages.rocm-runtime (rocmPackages_6.rocm-runtime)
- rocmPackages.rocm-smi (rocmPackages_6.rocm-smi)
- rocmPackages.rocm-thunk (rocmPackages_6.rocm-thunk)
- rocmPackages.rocminfo (rocmPackages_6.rocminfo)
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
