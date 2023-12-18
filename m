From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rocmPackages_5: disallow further version upgrades, fixup links
Date: Mon, 18 Dec 2023 00:47:06 +0000
Message-ID: <274980.c1859362087@nixpkgs.nixlore.dev>
In-Reply-To: <274980@nixpkgs.nixlore.dev>
References: <274980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274980#issuecomment-1859362087
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 274980` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- rocmPackages.llvm.flang
- rocmPackages.llvm.flang.doc
- rocmPackages.llvm.flang.info
- rocmPackages.llvm.flang.man
- rocmPackages.rdc
- rocmPackages.rdc.doc
- rocmPackages_5.llvm.flang
- rocmPackages_5.llvm.flang.doc
- rocmPackages_5.llvm.flang.info
- rocmPackages_5.llvm.flang.man
- rocmPackages_5.rdc
- rocmPackages_5.rdc.doc

  60 packages built:

- blender-hip
- magma (magma-hip ,magma_2_7_2)
- magma_2_6_2
- opensyclWithRocm
- python310Packages.torchWithRocm
- python310Packages.torchWithRocm.cxxdev
- python310Packages.torchWithRocm.dev
- python310Packages.torchWithRocm.dist
- python310Packages.torchWithRocm.lib
- python311Packages.torchWithRocm
- python311Packages.torchWithRocm.cxxdev
- python311Packages.torchWithRocm.dev
- python311Packages.torchWithRocm.dist
- python311Packages.torchWithRocm.lib
- rocmPackages.clr (rocmPackages_5.clr)
- rocmPackages.clr.icd (rocmPackages_5.clr.icd)
- rocmPackages.composable_kernel (rocmPackages_5.composable_kernel)
- rocmPackages.hipblas (rocmPackages_5.hipblas)
- rocmPackages.hipcub (rocmPackages_5.hipcub)
- rocmPackages.hipfft (rocmPackages_5.hipfft)
- rocmPackages.hiprand (rocmPackages.rocrand ,rocmPackages_5.hiprand ,rocmPackages_5.rocrand)
- rocmPackages.hipsolver (rocmPackages_5.hipsolver)
- rocmPackages.hipsparse (rocmPackages_5.hipsparse)
- rocmPackages.llvm.mlir (rocmPackages_5.llvm.mlir)
- rocmPackages.llvm.openmp (rocmPackages_5.llvm.openmp)
- rocmPackages.llvm.openmp.doc (rocmPackages_5.llvm.openmp.doc)
- rocmPackages.llvm.openmp.info (rocmPackages_5.llvm.openmp.info)
- rocmPackages.llvm.openmp.man (rocmPackages_5.llvm.openmp.man)
- rocmPackages.migraphx (rocmPackages_5.migraphx)
- rocmPackages.miopen (rocmPackages.miopen-hip ,rocmPackages_5.miopen ,rocmPackages_5.miopen-hip)
- rocmPackages.miopen-opencl (rocmPackages_5.miopen-opencl)
- rocmPackages.miopengemm (rocmPackages_5.miopengemm)
- rocmPackages.miopengemm.doc (rocmPackages_5.miopengemm.doc)
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip ,rocmPackages_5.mivisionx ,rocmPackages_5.mivisionx-hip)
- rocmPackages.mivisionx-cpu (rocmPackages_5.mivisionx-cpu)
- rocmPackages.mivisionx-opencl (rocmPackages_5.mivisionx-opencl)
- rocmPackages.rccl (rocmPackages_5.rccl)
- rocmPackages.rocalution (rocmPackages_5.rocalution)
- rocmPackages.rocblas (rocmPackages_5.rocblas)
- rocmPackages.rocdbgapi (rocmPackages_5.rocdbgapi)
- rocmPackages.rocdbgapi.doc (rocmPackages_5.rocdbgapi.doc)
- rocmPackages.rocfft (rocmPackages_5.rocfft)
- rocmPackages.rocm-runtime (rocmPackages_5.rocm-runtime)
- rocmPackages.rocminfo (rocmPackages_5.rocminfo)
- rocmPackages.rocmlir (rocmPackages_5.rocmlir)
- rocmPackages.rocmlir-rock (rocmPackages_5.rocmlir-rock)
- rocmPackages.rocmlir.external (rocmPackages_5.rocmlir.external)
- rocmPackages.rocprim (rocmPackages_5.rocprim)
- rocmPackages.rocprofiler (rocmPackages_5.rocprofiler)
- rocmPackages.rocr-debug-agent (rocmPackages_5.rocr-debug-agent)
- rocmPackages.rocsolver (rocmPackages_5.rocsolver)
- rocmPackages.rocsparse (rocmPackages_5.rocsparse)
- rocmPackages.rocthrust (rocmPackages_5.rocthrust)
- rocmPackages.roctracer (rocmPackages_5.roctracer)
- rocmPackages.rocwmma (rocmPackages_5.rocwmma)
- rocmPackages.rpp (rocmPackages.rpp-hip ,rocmPackages_5.rpp ,rocmPackages_5.rpp-hip)
- rocmPackages.rpp-cpu (rocmPackages_5.rpp-cpu)
- rocmPackages.rpp-opencl (rocmPackages_5.rpp-opencl)
- rocmPackages.tensile (rocmPackages_5.tensile)
- rocmPackages.tensile.dist (rocmPackages_5.tensile.dist)
