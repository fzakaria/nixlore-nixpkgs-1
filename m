From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: bump the default 11 -> 12
Date: Fri, 24 Nov 2023 17:51:21 +0000
Message-ID: <269639.c1825959365@nixpkgs.nixlore.dev>
In-Reply-To: <269639@nixpkgs.nixlore.dev>
References: <269639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269639#issuecomment-1825959365
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 269639 --extra-nixpkgs-config '{ cudaSupport = true; cudaEnableForwardCompat = false; cudaCapabilities = [ "8.6" ]; allowUnfree = true; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages marked as broken and skipped:

- cudaPackages.nvidia_driver
- cudaPackages.nvidia_driver.bin
- cudaPackages.nvidia_driver.lib
- python310Packages.bitsandbytes
- python310Packages.bitsandbytes.dist
- python310Packages.openllm
- python310Packages.openllm.dist
- python310Packages.shap
- python310Packages.shap.dist
- python310Packages.theanoWithCuda
- python310Packages.theanoWithCuda.dist
- python310Packages.tiny-cuda-nn
- python311Packages.bitsandbytes
- python311Packages.bitsandbytes.dist
- python311Packages.openllm
- python311Packages.openllm.dist
- python311Packages.shap
- python311Packages.shap.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist
- python311Packages.tiny-cuda-nn
- truecrack-cuda

  29 packages failed to build:

- colmapWithCuda
- cudaPackages.cuda-samples
- cudaPackages.cutensor
- cudaPackages.cutensor.dev
- cudaPackages.nsight_compute (cudaPackages.nsight_compute.bin)
- faissWithCuda
- faissWithCuda.demos
- magma_2_6_2
- mathematica-cuda
- nvidia-thrust-cuda
- python310Packages.cupy
- python310Packages.cupy.dist
- python310Packages.encodec
- python310Packages.encodec.dist
- python310Packages.torchaudio-bin
- python310Packages.torchaudio-bin.dist
- python310Packages.torchvision-bin
- python310Packages.torchvision-bin.dist
- python311Packages.cupy
- python311Packages.cupy.dist
- python311Packages.encodec
- python311Packages.encodec.dist
- python311Packages.torchaudio-bin
- python311Packages.torchaudio-bin.dist
- python311Packages.torchvision-bin
- python311Packages.torchvision-bin.dist
- tiny-cuda-nn
- tts
- tts.dist

  86 packages built:

- cudaPackages.backendStdenv
- cudaPackages.cuda_cccl (cudaPackages.cuda_cccl.dev)
- cudaPackages.cuda_cudart (cudaPackages.cuda_cudart.dev ,cudaPackages.cuda_cudart.lib ,cudaPackages.cuda_cudart.static)
- cudaPackages.cuda_cuobjdump (cudaPackages.cuda_cuobjdump.bin)
- cudaPackages.cuda_cupti (cudaPackages.cuda_cupti.dev ,cudaPackages.cuda_cupti.lib ,cudaPackages.cuda_cupti.sample ,cudaPackages.cuda_cupti.static)
- cudaPackages.cuda_cuxxfilt (cudaPackages.cuda_cuxxfilt.bin ,cudaPackages.cuda_cuxxfilt.dev ,cudaPackages.cuda_cuxxfilt.static)
- cudaPackages.cuda_demo_suite
- cudaPackages.cuda_documentation
- cudaPackages.cuda_gdb (cudaPackages.cuda_gdb.bin)
- cudaPackages.cuda_nsight (cudaPackages.cuda_nsight.bin)
- cudaPackages.cuda_nvcc (cudaPackages.cuda_nvcc.bin ,cudaPackages.cuda_nvcc.dev ,cudaPackages.cuda_nvcc.static)
- cudaPackages.cuda_nvdisasm (cudaPackages.cuda_nvdisasm.bin)
- cudaPackages.cuda_nvml_dev (cudaPackages.cuda_nvml_dev.dev ,cudaPackages.cuda_nvml_dev.lib)
- cudaPackages.cuda_nvprof (cudaPackages.cuda_nvprof.bin ,cudaPackages.cuda_nvprof.lib)
- cudaPackages.cuda_nvprune (cudaPackages.cuda_nvprune.bin)
- cudaPackages.cuda_nvrtc (cudaPackages.cuda_nvrtc.dev ,cudaPackages.cuda_nvrtc.lib ,cudaPackages.cuda_nvrtc.static)
- cudaPackages.cuda_nvtx (cudaPackages.cuda_nvtx.dev ,cudaPackages.cuda_nvtx.lib)
- cudaPackages.cuda_nvvp (cudaPackages.cuda_nvvp.bin)
- cudaPackages.cuda_opencl (cudaPackages.cuda_opencl.dev ,cudaPackages.cuda_opencl.lib)
- cudaPackages.cuda_profiler_api (cudaPackages.cuda_profiler_api.dev)
- cudaPackages.cuda_sanitizer_api (cudaPackages.cuda_sanitizer_api.bin)
- cudatoolkit (cudaPackages.cudatoolkit)
- cudatoolkit.doc (cudaPackages.cudatoolkit.doc)
- cudatoolkit.lib (cudaPackages.cudatoolkit.lib)
- cudaPackages.cudnn (cudaPackages.cudnn.dev ,cudaPackages.cudnn.lib ,cudaPackages.cudnn.static ,cudaPackages.cudnn_8_9 ,cudaPackages.cudnn_8_9.dev ,cudaPackages.cudnn_8_9.lib ,cudaPackages.cudnn_8_9.static)
- cudaPackages.fabricmanager (cudaPackages.fabricmanager.bin ,cudaPackages.fabricmanager.dev ,cudaPackages.fabricmanager.lib)
- cudaPackages.libcublas (cudaPackages.libcublas.dev ,cudaPackages.libcublas.lib ,cudaPackages.libcublas.static)
- cudaPackages.libcufft (cudaPackages.libcufft.dev ,cudaPackages.libcufft.lib ,cudaPackages.libcufft.static)
- cudaPackages.libcufile (cudaPackages.libcufile.dev ,cudaPackages.libcufile.lib ,cudaPackages.libcufile.sample ,cudaPackages.libcufile.static)
- cudaPackages.libcurand (cudaPackages.libcurand.dev ,cudaPackages.libcurand.lib ,cudaPackages.libcurand.static)
- cudaPackages.libcusolver (cudaPackages.libcusolver.dev ,cudaPackages.libcusolver.lib ,cudaPackages.libcusolver.static)
- cudaPackages.libcusparse (cudaPackages.libcusparse.dev ,cudaPackages.libcusparse.lib ,cudaPackages.libcusparse.static)
- cudaPackages.libnpp (cudaPackages.libnpp.dev ,cudaPackages.libnpp.lib ,cudaPackages.libnpp.static)
- cudaPackages.libnvidia_nscq (cudaPackages.libnvidia_nscq.bin ,cudaPackages.libnvidia_nscq.dev ,cudaPackages.libnvidia_nscq.lib)
- cudaPackages.libnvjitlink (cudaPackages.libnvjitlink.dev ,cudaPackages.libnvjitlink.lib ,cudaPackages.libnvjitlink.static)
- cudaPackages.libnvjpeg (cudaPackages.libnvjpeg.dev ,cudaPackages.libnvjpeg.lib ,cudaPackages.libnvjpeg.static)
- cudaPackages.libnvvm_samples
- cudaPackages.nccl
- cudaPackages.nccl-tests
- cudaPackages.nccl.dev
- cudaPackages.nsight_systems (cudaPackages.nsight_systems.bin)
- cudaPackages.nvidia_fs
- cudaPackages.saxpy
- cudaPackages.setupCudaHook
- dcgm
- gpu-burn
- gwe
- katagoWithCuda
- librealsenseWithCuda
- librealsenseWithCuda.dev
- magma (magma-cuda ,magma_2_7_2)
- magma-cuda-static
- nvtop
- nvtop-nvidia
- prometheus-dcgm-exporter
- python310Packages.lightgbm
- python310Packages.lightgbm.dist
- python310Packages.numbaWithCuda
- python310Packages.numbaWithCuda.dist
- python310Packages.openai-triton-bin
- python310Packages.openai-triton-bin.dist
- python310Packages.openai-triton-cuda
- python310Packages.openai-triton-cuda.dist
- python310Packages.pycuda
- python310Packages.pycuda.dist
- python310Packages.pynvml
- python310Packages.pynvml.dist
- python310Packages.pyrealsense2WithCuda
- python310Packages.pyrealsense2WithCuda.dev
- python311Packages.lightgbm
- python311Packages.lightgbm.dist
- python311Packages.numbaWithCuda
- python311Packages.numbaWithCuda.dist
- python311Packages.openai-triton-bin
- python311Packages.openai-triton-bin.dist
- python311Packages.openai-triton-cuda
- python311Packages.openai-triton-cuda.dist
- python311Packages.pycuda
- python311Packages.pycuda.dist
- python311Packages.pynvml
- python311Packages.pynvml.dist
- python311Packages.pyrealsense2WithCuda
- python311Packages.pyrealsense2WithCuda.dev
- xgboostWithCuda
- xpraWithNvenc
- xpraWithNvenc.dist
