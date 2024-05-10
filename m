From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.24 -> 0.4.28
Date: Fri, 10 May 2024 10:53:35 +0000
Message-ID: <291705.c2104398507@nixpkgs.nixlore.dev>
In-Reply-To: <291705@nixpkgs.nixlore.dev>
References: <291705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291705#issuecomment-2104398507
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 291705` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  37 packages marked as broken and skipped:

- cudaPackages_11.autoAddCudaCompatRunpath
- cudaPackages_11.nccl-tests
- cudaPackages_11.nvidia_driver
- cudaPackages_11.nvidia_driver.bin
- cudaPackages_11.nvidia_driver.lib
- cudaPackages_11.tensorrt
- cudaPackages_11.tensorrt.bin
- cudaPackages_11.tensorrt.dev
- cudaPackages_11.tensorrt.lib
- cudaPackages_11.tensorrt.python
- cudaPackages_11.tensorrt.sample
- cudaPackages_11.tensorrt.static
- cudaPackages_11.tensorrt_8_5
- cudaPackages_11.tensorrt_8_5.bin
- cudaPackages_11.tensorrt_8_5.dev
- cudaPackages_11.tensorrt_8_5.lib
- cudaPackages_11.tensorrt_8_5.python
- cudaPackages_11.tensorrt_8_5.sample
- cudaPackages_11.tensorrt_8_5.static
- python311Packages.aeppl
- python311Packages.aeppl.dist
- python311Packages.aesara
- python311Packages.aesara.dist
- python311Packages.torchrl
- python311Packages.torchrl.dist
- python311Packages.treeo
- python311Packages.treeo.dist
- python312Packages.aeppl
- python312Packages.aeppl.dist
- python312Packages.aesara
- python312Packages.aesara.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.treeo
- python312Packages.treeo.dist

  20 packages failed to build:

- cudaPackages_11.cuda_gdb (cudaPackages_11.cuda_gdb.bin)
- cudaPackages_11.cudatoolkit
- cudaPackages_11.libcudla
- cudaPackages_11.libcufile
- cudaPackages_11.nsight_systems (cudaPackages_11.nsight_systems.bin)
- cudaPackages_11.nvidia_fs
- python311Packages.augmax
- python311Packages.augmax.dist
- python311Packages.bambi
- python311Packages.bambi.dist
- python311Packages.blackjax
- python311Packages.blackjax.dist
- python311Packages.islpy
- python311Packages.islpy.dist
- python311Packages.jaxopt
- python311Packages.jaxopt.dist
- python311Packages.loopy
- python311Packages.loopy.dist
- python311Packages.nanobind
- python311Packages.nanobind.dist

  119 packages built:

- cudaPackages_11.backendStdenv
- cudaPackages_11.cuda_cccl (cudaPackages_11.cuda_cccl.dev)
- cudaPackages_11.cuda_cudart (cudaPackages_11.cuda_cudart.dev ,cudaPackages_11.cuda_cudart.lib ,cudaPackages_11.cuda_cudart.static ,cudaPackages_11.cuda_cudart.stubs)
- cudaPackages_11.cuda_cuobjdump (cudaPackages_11.cuda_cuobjdump.bin)
- cudaPackages_11.cuda_cupti (cudaPackages_11.cuda_cupti.dev ,cudaPackages_11.cuda_cupti.lib ,cudaPackages_11.cuda_cupti.sample)
- cudaPackages_11.cuda_cuxxfilt (cudaPackages_11.cuda_cuxxfilt.bin ,cudaPackages_11.cuda_cuxxfilt.dev ,cudaPackages_11.cuda_cuxxfilt.static)
- cudaPackages_11.cuda_documentation
- cudaPackages_11.cuda_nvcc (cudaPackages_11.cuda_nvcc.bin ,cudaPackages_11.cuda_nvcc.dev ,cudaPackages_11.cuda_nvcc.static)
- cudaPackages_11.cuda_nvdisasm (cudaPackages_11.cuda_nvdisasm.bin)
- cudaPackages_11.cuda_nvml_dev (cudaPackages_11.cuda_nvml_dev.dev ,cudaPackages_11.cuda_nvml_dev.lib)
- cudaPackages_11.cuda_nvprune (cudaPackages_11.cuda_nvprune.bin)
- cudaPackages_11.cuda_nvrtc (cudaPackages_11.cuda_nvrtc.dev ,cudaPackages_11.cuda_nvrtc.lib ,cudaPackages_11.cuda_nvrtc.static)
- cudaPackages_11.cuda_nvtx (cudaPackages_11.cuda_nvtx.dev ,cudaPackages_11.cuda_nvtx.lib)
- cudaPackages_11.cuda_profiler_api (cudaPackages_11.cuda_profiler_api.dev)
- cudaPackages_11.cuda_sanitizer_api (cudaPackages_11.cuda_sanitizer_api.bin)
- cudaPackages_11.cudnn (cudaPackages_11.cudnn.dev ,cudaPackages_11.cudnn.lib ,cudaPackages_11.cudnn.static ,cudaPackages_11.cudnn_8_9 ,cudaPackages_11.cudnn_8_9.dev ,cudaPackages_11.cudnn_8_9.lib ,cudaPackages_11.cudnn_8_9.static)
- cudaPackages_11.cudnn_8_6 (cudaPackages_11.cudnn_8_6.dev ,cudaPackages_11.cudnn_8_6.lib ,cudaPackages_11.cudnn_8_6.static)
- cudaPackages_11.cudnn_8_7 (cudaPackages_11.cudnn_8_7.dev ,cudaPackages_11.cudnn_8_7.lib ,cudaPackages_11.cudnn_8_7.static)
- cudaPackages_11.cudnn_8_8 (cudaPackages_11.cudnn_8_8.dev ,cudaPackages_11.cudnn_8_8.lib ,cudaPackages_11.cudnn_8_8.static)
- cudaPackages_11.cutensor (cudaPackages_11.cutensor.dev ,cudaPackages_11.cutensor.lib ,cudaPackages_11.cutensor.static)
- cudaPackages_11.cutensor_1_3 (cudaPackages_11.cutensor_1_3.dev ,cudaPackages_11.cutensor_1_3.lib ,cudaPackages_11.cutensor_1_3.static)
- cudaPackages_11.cutensor_1_4 (cudaPackages_11.cutensor_1_4.dev ,cudaPackages_11.cutensor_1_4.lib ,cudaPackages_11.cutensor_1_4.static)
- cudaPackages_11.cutensor_1_5 (cudaPackages_11.cutensor_1_5.dev ,cudaPackages_11.cutensor_1_5.lib ,cudaPackages_11.cutensor_1_5.static)
- cudaPackages_11.cutensor_1_6 (cudaPackages_11.cutensor_1_6.dev ,cudaPackages_11.cutensor_1_6.lib ,cudaPackages_11.cutensor_1_6.static)
- cudaPackages_11.fabricmanager (cudaPackages_11.fabricmanager.bin ,cudaPackages_11.fabricmanager.dev ,cudaPackages_11.fabricmanager.lib)
- cudaPackages_11.libcublas (cudaPackages_11.libcublas.dev ,cudaPackages_11.libcublas.lib ,cudaPackages_11.libcublas.static)
- cudaPackages_11.libcufft (cudaPackages_11.libcufft.dev ,cudaPackages_11.libcufft.lib ,cudaPackages_11.libcufft.static)
- cudaPackages_11.libcurand (cudaPackages_11.libcurand.dev ,cudaPackages_11.libcurand.lib ,cudaPackages_11.libcurand.static)
- cudaPackages_11.libcusolver (cudaPackages_11.libcusolver.dev ,cudaPackages_11.libcusolver.lib ,cudaPackages_11.libcusolver.static)
- cudaPackages_11.libcusparse (cudaPackages_11.libcusparse.dev ,cudaPackages_11.libcusparse.lib ,cudaPackages_11.libcusparse.static)
- cudaPackages_11.libnpp (cudaPackages_11.libnpp.dev ,cudaPackages_11.libnpp.lib ,cudaPackages_11.libnpp.static)
- cudaPackages_11.libnvidia_nscq (cudaPackages_11.libnvidia_nscq.lib)
- cudaPackages_11.libnvjpeg (cudaPackages_11.libnvjpeg.dev ,cudaPackages_11.libnvjpeg.lib ,cudaPackages_11.libnvjpeg.static)
- cudaPackages_11.markForCudatoolkitRootHook
- cudaPackages_11.nccl
- cudaPackages_11.nccl.dev
- cudaPackages_11.nsight_compute (cudaPackages_11.nsight_compute.bin)
- cudaPackages_11.saxpy
- cudaPackages_11.setupCudaHook
- minari (python311Packages.minari)
- minari.dist (python311Packages.minari.dist)
- python311Packages.arviz
- python311Packages.arviz.dist
- python311Packages.awkward
- python311Packages.awkward.dist
- python311Packages.chex
- python311Packages.chex.dist
- python311Packages.coffea
- python311Packages.coffea.dist
- python311Packages.correctionlib
- python311Packages.correctionlib.dist
- python311Packages.dask-awkward
- python311Packages.dask-awkward.dist
- python311Packages.equinox
- python311Packages.equinox.dist
- python311Packages.gymnasium
- python311Packages.gymnasium.dist
- python311Packages.jax
- python311Packages.jax.dist
- python311Packages.jaxlib (python311Packages.jaxlib-build ,python311Packages.jaxlibWithoutCuda)
- python311Packages.jaxlib.dist (python311Packages.jaxlib-build.dist ,python311Packages.jaxlibWithoutCuda.dist)
- python311Packages.jmp
- python311Packages.jmp.dist
- python311Packages.mplhep
- python311Packages.mplhep.dist
- python311Packages.numpyro
- python311Packages.numpyro.dist
- python311Packages.objax
- python311Packages.objax.dist
- python311Packages.optax
- python311Packages.optax.dist
- python311Packages.optax.testsout
- python311Packages.pettingzoo
- python311Packages.pettingzoo.dist
- python311Packages.pymc
- python311Packages.pymc.dist
- python311Packages.pytensor
- python311Packages.pytensor.dist
- python311Packages.shimmy
- python311Packages.shimmy.dist
- python311Packages.skrl
- python311Packages.skrl.dist
- python311Packages.uproot
- python311Packages.uproot.dist
- python311Packages.vector
- python311Packages.vector.dist
- python312Packages.awkward
- python312Packages.awkward.dist
- python312Packages.chex
- python312Packages.chex.dist
- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.correctionlib
- python312Packages.correctionlib.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.equinox
- python312Packages.equinox.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.jax
- python312Packages.jax.dist
- python312Packages.jaxlib (python312Packages.jaxlib-build ,python312Packages.jaxlibWithoutCuda)
- python312Packages.jaxlib.dist (python312Packages.jaxlib-build.dist ,python312Packages.jaxlibWithoutCuda.dist)
- python312Packages.jmp
- python312Packages.jmp.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.optax
- python312Packages.optax.dist
- python312Packages.optax.testsout
- python312Packages.uproot
- python312Packages.uproot.dist
- python312Packages.vector
- python312Packages.vector.dist
