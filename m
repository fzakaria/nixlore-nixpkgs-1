From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Sat, 30 Mar 2024 11:45:48 +0000
Message-ID: <298388.c2028024023@nixpkgs.nixlore.dev>
In-Reply-To: <298388@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#issuecomment-2028024023
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 298388` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages marked as broken and skipped:

- rocmPackages.llvm.flang
- rocmPackages.llvm.flang.doc
- rocmPackages.llvm.flang.info
- rocmPackages.llvm.flang.man
- rocmPackages.migraphx
- rocmPackages.rdc
- rocmPackages.rdc.doc
- rocmPackages_6.llvm.flang
- rocmPackages_6.llvm.flang.doc
- rocmPackages_6.llvm.flang.info
- rocmPackages_6.llvm.flang.man
- rocmPackages_6.migraphx
- rocmPackages_6.rdc
- rocmPackages_6.rdc.doc

  40 packages built:

- blender-hip
- rocmPackages.clr (rocmPackages_6.clr)
- rocmPackages.clr.icd (rocmPackages_6.clr.icd)
- rocmPackages.composable_kernel (rocmPackages_6.composable_kernel)
- rocmPackages.hipblas (rocmPackages_6.hipblas)
- rocmPackages.hipcub (rocmPackages_6.hipcub)
- rocmPackages.hipfft (rocmPackages_6.hipfft)
- rocmPackages.hiprand (rocmPackages.rocrand ,rocmPackages_6.hiprand ,rocmPackages_6.rocrand)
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
