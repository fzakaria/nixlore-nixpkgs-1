From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.cudatoolkit: fix the setupCudaHook not being propagated correctly
Date: Mon, 11 Dec 2023 17:18:18 +0000
Message-ID: <273048.c1850518406@nixpkgs.nixlore.dev>
In-Reply-To: <273048@nixpkgs.nixlore.dev>
References: <273048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273048#issuecomment-1850518406
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `aarch64-darwin`

Result of `nixpkgs-review pr 273048 --extra-nixpkgs-config '{ allowUnfree = true; allowBroken = false; cudaSupport = false; }'` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

## `x86_64-darwin`

Result of `nixpkgs-review pr 273048 --extra-nixpkgs-config '{ allowUnfree = true; allowBroken = false; cudaSupport = false; }'` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

## `aarch64-linux`

### Jetson

Result of `nixpkgs-review pr 273048 --extra-nixpkgs-config '{ allowUnfree = true; allowBroken = false; cudaSupport = true; cudaCapabilities = [ "7.2" ]; }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  59 packages marked as broken and skipped:

- caffeWithCuda
- caffeWithCuda.bin
- colmapWithCuda
- cudaPackages_10.cutensor
- cudaPackages_10.cutensor_1_3
- cudaPackages_10.cutensor_1_4
- cudaPackages_10.cutensor_1_5
- cudaPackages_10.cutensor_1_6
- cudaPackages_10.cutensor_1_7
- cudaPackages_10.nccl
- cudaPackages_10.nccl-tests
- dcgm
- gpu-burn
- gwe
- librealsenseWithCuda
- librealsenseWithCuda.dev
- nvtop
- nvtop-nvidia
- prometheus-dcgm-exporter
- python310Packages.caffeWithCuda
- python310Packages.caffeWithCuda.bin
- python310Packages.lightgbm
- python310Packages.lightgbm.dist
- python310Packages.numbaWithCuda
- python310Packages.numbaWithCuda.dist
- python310Packages.pycuda
- python310Packages.pycuda.dist
- python310Packages.pynvml
- python310Packages.pynvml.dist
- python310Packages.pyrealsense2WithCuda
- python310Packages.pyrealsense2WithCuda.dev
- python310Packages.shap
- python310Packages.shap.dist
- python310Packages.tensorflowWithCuda
- python310Packages.tensorflowWithCuda.dist
- python310Packages.theanoWithCuda
- python310Packages.theanoWithCuda.dist
- python311Packages.caffeWithCuda
- python311Packages.caffeWithCuda.bin
- python311Packages.lightgbm
- python311Packages.lightgbm.dist
- python311Packages.numbaWithCuda
- python311Packages.numbaWithCuda.dist
- python311Packages.pycuda
- python311Packages.pycuda.dist
- python311Packages.pynvml
- python311Packages.pynvml.dist
- python311Packages.pyrealsense2WithCuda
- python311Packages.pyrealsense2WithCuda.dev
- python311Packages.shap
- python311Packages.shap.dist
- python311Packages.tensorflowWithCuda
- python311Packages.tensorflowWithCuda.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist
- truecrack-cuda
- xgboostWithCuda
- xpraWithNvenc
- xpraWithNvenc.dist

### Non-Jetson

Result of `nixpkgs-review pr 273048 --extra-nixpkgs-config '{ allowUnfree = true; allowBroken = false; cudaSupport = true; cudaCapabilities = [ "7.5" ]; }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  78 packages marked as broken and skipped:

- caffeWithCuda
- caffeWithCuda.bin
- colmapWithCuda
- cudaPackages_10.cutensor
- cudaPackages_10.cutensor.dev
- cudaPackages_10.cutensor.lib
- cudaPackages_10.cutensor.static
- cudaPackages_10.cutensor_1_3
- cudaPackages_10.cutensor_1_3.dev
- cudaPackages_10.cutensor_1_3.lib
- cudaPackages_10.cutensor_1_3.static
- cudaPackages_10.cutensor_1_4
- cudaPackages_10.cutensor_1_4.dev
- cudaPackages_10.cutensor_1_4.lib
- cudaPackages_10.cutensor_1_4.static
- cudaPackages_10.cutensor_1_5
- cudaPackages_10.cutensor_1_5.dev
- cudaPackages_10.cutensor_1_5.lib
- cudaPackages_10.cutensor_1_5.static
- cudaPackages_10.cutensor_1_6
- cudaPackages_10.cutensor_1_6.dev
- cudaPackages_10.cutensor_1_6.lib
- cudaPackages_10.cutensor_1_6.static
- cudaPackages_10.cutensor_1_7
- cudaPackages_10.cutensor_1_7.dev
- cudaPackages_10.cutensor_1_7.lib
- cudaPackages_10.cutensor_1_7.static
- cudaPackages_10.nccl
- cudaPackages_10.nccl-tests
- cudaPackages_10.nccl.dev
- dcgm
- gpu-burn
- gwe
- librealsenseWithCuda
- librealsenseWithCuda.dev
- nvtop
- nvtop-nvidia
- prometheus-dcgm-exporter
- python310Packages.caffeWithCuda
- python310Packages.caffeWithCuda.bin
- python310Packages.lightgbm
- python310Packages.lightgbm.dist
- python310Packages.numbaWithCuda
- python310Packages.numbaWithCuda.dist
- python310Packages.pycuda
- python310Packages.pycuda.dist
- python310Packages.pynvml
- python310Packages.pynvml.dist
- python310Packages.pyrealsense2WithCuda
- python310Packages.pyrealsense2WithCuda.dev
- python310Packages.shap
- python310Packages.shap.dist
- python310Packages.tensorflowWithCuda
- python310Packages.tensorflowWithCuda.dist
- python310Packages.theanoWithCuda
- python310Packages.theanoWithCuda.dist
- python311Packages.caffeWithCuda
- python311Packages.caffeWithCuda.bin
- python311Packages.lightgbm
- python311Packages.lightgbm.dist
- python311Packages.numbaWithCuda
- python311Packages.numbaWithCuda.dist
- python311Packages.pycuda
- python311Packages.pycuda.dist
- python311Packages.pynvml
- python311Packages.pynvml.dist
- python311Packages.pyrealsense2WithCuda
- python311Packages.pyrealsense2WithCuda.dev
- python311Packages.shap
- python311Packages.shap.dist
- python311Packages.tensorflowWithCuda
- python311Packages.tensorflowWithCuda.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist
- truecrack-cuda
- xgboostWithCuda
- xpraWithNvenc
- xpraWithNvenc.dist

### Non-CUDA

Result of `nixpkgs-review pr 273048 --extra-nixpkgs-config '{ allowUnfree = true; allowBroken = false; cudaSupport = false; }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  78 packages marked as broken and skipped:

- caffeWithCuda
- caffeWithCuda.bin
- colmapWithCuda
- cudaPackages_10.cutensor
- cudaPackages_10.cutensor.dev
- cudaPackages_10.cutensor.lib
- cudaPackages_10.cutensor.static
- cudaPackages_10.cutensor_1_3
- cudaPackages_10.cutensor_1_3.dev
- cudaPackages_10.cutensor_1_3.lib
- cudaPackages_10.cutensor_1_3.static
- cudaPackages_10.cutensor_1_4
- cudaPackages_10.cutensor_1_4.dev
- cudaPackages_10.cutensor_1_4.lib
- cudaPackages_10.cutensor_1_4.static
- cudaPackages_10.cutensor_1_5
- cudaPackages_10.cutensor_1_5.dev
- cudaPackages_10.cutensor_1_5.lib
- cudaPackages_10.cutensor_1_5.static
- cudaPackages_10.cutensor_1_6
- cudaPackages_10.cutensor_1_6.dev
- cudaPackages_10.cutensor_1_6.lib
- cudaPackages_10.cutensor_1_6.static
- cudaPackages_10.cutensor_1_7
- cudaPackages_10.cutensor_1_7.dev
- cudaPackages_10.cutensor_1_7.lib
- cudaPackages_10.cutensor_1_7.static
- cudaPackages_10.nccl
- cudaPackages_10.nccl-tests
- cudaPackages_10.nccl.dev
- dcgm
- gpu-burn
- gwe
- librealsenseWithCuda
- librealsenseWithCuda.dev
- nvtop
- nvtop-nvidia
- prometheus-dcgm-exporter
- python310Packages.caffeWithCuda
- python310Packages.caffeWithCuda.bin
- python310Packages.lightgbm
- python310Packages.lightgbm.dist
- python310Packages.numbaWithCuda
- python310Packages.numbaWithCuda.dist
- python310Packages.pycuda
- python310Packages.pycuda.dist
- python310Packages.pynvml
- python310Packages.pynvml.dist
- python310Packages.pyrealsense2WithCuda
- python310Packages.pyrealsense2WithCuda.dev
- python310Packages.shap
- python310Packages.shap.dist
- python310Packages.tensorflowWithCuda
- python310Packages.tensorflowWithCuda.dist
- python310Packages.theanoWithCuda
- python310Packages.theanoWithCuda.dist
- python311Packages.caffeWithCuda
- python311Packages.caffeWithCuda.bin
- python311Packages.lightgbm
- python311Packages.lightgbm.dist
- python311Packages.numbaWithCuda
- python311Packages.numbaWithCuda.dist
- python311Packages.pycuda
- python311Packages.pycuda.dist
- python311Packages.pynvml
- python311Packages.pynvml.dist
- python311Packages.pyrealsense2WithCuda
- python311Packages.pyrealsense2WithCuda.dev
- python311Packages.shap
- python311Packages.shap.dist
- python311Packages.tensorflowWithCuda
- python311Packages.tensorflowWithCuda.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist
- truecrack-cuda
- xgboostWithCuda
- xpraWithNvenc
- xpraWithNvenc.dist

## `x86_64-linux`

### Non-Jetson
```console
PR=273048; \
SYSTEM="x86_64-linux"; \
CUDA_SUPPORT="true"; \
CUDA_CAPABILITIES='[ "7.5" ]'; \
nixpkgs-review pr "$PR" \
  --system "$SYSTEM" \
  --no-shell \
  --checkout commit \
  --allow aliases \
  --build-args "--max-jobs 1" \
  --extra-nixpkgs-config "{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = ${CUDA_SUPPORT:-false};
    cudaCapabilities = ${CUDA_CAPABILITIES:-[]};
  }"
```
Result of `nixpkgs-review pr 273048 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = true;
    cudaCapabilities = [ "7.5" ];
  }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  52 packages marked as broken and skipped:

- caffe
- caffe.bin
- caffeWithCuda
- caffeWithCuda.bin
- cudaPackages_10.tensorrt
- cudaPackages_10.tensorrt.bin
- cudaPackages_10.tensorrt.dev
- cudaPackages_10.tensorrt.lib
- cudaPackages_10.tensorrt.python
- cudaPackages_10.tensorrt.sample
- cudaPackages_10.tensorrt.static
- cudaPackages_10.tensorrt_8_0
- cudaPackages_10.tensorrt_8_0.bin
- cudaPackages_10.tensorrt_8_0.dev
- cudaPackages_10.tensorrt_8_0.lib
- cudaPackages_10.tensorrt_8_0.python
- cudaPackages_10.tensorrt_8_0.sample
- cudaPackages_10.tensorrt_8_0.static
- cudaPackages_10.tensorrt_8_2
- cudaPackages_10.tensorrt_8_2.bin
- cudaPackages_10.tensorrt_8_2.dev
- cudaPackages_10.tensorrt_8_2.lib
- cudaPackages_10.tensorrt_8_2.python
- cudaPackages_10.tensorrt_8_2.sample
- cudaPackages_10.tensorrt_8_2.static
- cudaPackages_10.tensorrt_8_4
- cudaPackages_10.tensorrt_8_4.bin
- cudaPackages_10.tensorrt_8_4.dev
- cudaPackages_10.tensorrt_8_4.lib
- cudaPackages_10.tensorrt_8_4.python
- cudaPackages_10.tensorrt_8_4.sample
- cudaPackages_10.tensorrt_8_4.static
- cudaPackages_10.tensorrt_8_5
- cudaPackages_10.tensorrt_8_5.bin
- cudaPackages_10.tensorrt_8_5.dev
- cudaPackages_10.tensorrt_8_5.lib
- cudaPackages_10.tensorrt_8_5.python
- cudaPackages_10.tensorrt_8_5.sample
- cudaPackages_10.tensorrt_8_5.static
- python310Packages.caffe
- python310Packages.caffe.bin
- python310Packages.caffeWithCuda
- python310Packages.caffeWithCuda.bin
- python310Packages.theanoWithCuda
- python310Packages.theanoWithCuda.dist
- python311Packages.caffe
- python311Packages.caffe.bin
- python311Packages.caffeWithCuda
- python311Packages.caffeWithCuda.bin
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist
- truecrack-cuda

  21 packages failed to build:

- colmapWithCuda
- cudaPackages_10.cuda-samples
- cudaPackages_10.cudnn_7_6 (cudaPackages_10.cudnn_7_6.dev ,cudaPackages_10.cudnn_7_6.lib ,cudaPackages_10.cudnn_7_6.static)
- cudaPackages_10.cutensor (cudaPackages_10.cutensor.dev ,cudaPackages_10.cutensor.lib ,cudaPackages_10.cutensor.static ,cudaPackages_10.cutensor_1_7 ,cudaPackages_10.cutensor_1_7.dev ,cudaPackages_10.cutensor_1_7.lib ,cudaPackages_10.cutensor_1_7.static)
- cudaPackages_10.cutensor_1_3 (cudaPackages_10.cutensor_1_3.dev ,cudaPackages_10.cutensor_1_3.lib ,cudaPackages_10.cutensor_1_3.static)
- cudaPackages_10.cutensor_1_4 (cudaPackages_10.cutensor_1_4.dev ,cudaPackages_10.cutensor_1_4.lib ,cudaPackages_10.cutensor_1_4.static)
- cudaPackages_10.cutensor_1_5 (cudaPackages_10.cutensor_1_5.dev ,cudaPackages_10.cutensor_1_5.lib ,cudaPackages_10.cutensor_1_5.static)
- cudaPackages_10.cutensor_1_6 (cudaPackages_10.cutensor_1_6.dev ,cudaPackages_10.cutensor_1_6.lib ,cudaPackages_10.cutensor_1_6.static)
- cudaPackages_10.nccl
- cudaPackages_10.nccl-tests
- cudaPackages_10.nccl.dev
- cudaPackages_12.cuda-samples
- katagoWithCuda
- python310Packages.lightgbm
- python310Packages.lightgbm.dist
- python310Packages.shap
- python310Packages.shap.dist
- python311Packages.lightgbm
- python311Packages.lightgbm.dist
- python311Packages.shap
- python311Packages.shap.dist

  54 packages built:

- cudaPackages.cuda-samples (cudaPackagesGoogle.cuda-samples ,cudaPackages_11.cuda-samples)
- cudatoolkit (cudaPackages.cudatoolkit ,cudatoolkit_11)
- cudatoolkit.doc (cudaPackages.cudatoolkit.doc ,cudatoolkit_11.doc)
- cudatoolkit.lib (cudaPackages.cudatoolkit.lib ,cudatoolkit_11.lib)
- cudaPackages_10.cudatoolkit
- cudaPackages_10.cudatoolkit.doc
- cudaPackages_10.cudatoolkit.lib
- cudaPackages_10.cudnn (cudaPackages_10.cudnn.dev ,cudaPackages_10.cudnn.lib ,cudaPackages_10.cudnn.static ,cudaPackages_10.cudnn_8_7 ,cudaPackages_10.cudnn_8_7.dev ,cudaPackages_10.cudnn_8_7.lib ,cudaPackages_10.cudnn_8_7.static)
- cudaPackages_10.cudnn_8_0 (cudaPackages_10.cudnn_8_0.dev ,cudaPackages_10.cudnn_8_0.lib ,cudaPackages_10.cudnn_8_0.static)
- cudaPackages_10.cudnn_8_1 (cudaPackages_10.cudnn_8_1.dev ,cudaPackages_10.cudnn_8_1.lib ,cudaPackages_10.cudnn_8_1.static)
- cudaPackages_10.cudnn_8_2 (cudaPackages_10.cudnn_8_2.dev ,cudaPackages_10.cudnn_8_2.lib ,cudaPackages_10.cudnn_8_2.static)
- cudaPackages_10.cudnn_8_3 (cudaPackages_10.cudnn_8_3.dev ,cudaPackages_10.cudnn_8_3.lib ,cudaPackages_10.cudnn_8_3.static)
- cudaPackages_10.cudnn_8_4 (cudaPackages_10.cudnn_8_4.dev ,cudaPackages_10.cudnn_8_4.lib ,cudaPackages_10.cudnn_8_4.static)
- cudaPackages_10.cudnn_8_5 (cudaPackages_10.cudnn_8_5.dev ,cudaPackages_10.cudnn_8_5.lib ,cudaPackages_10.cudnn_8_5.static)
- cudaPackages_10.cudnn_8_6 (cudaPackages_10.cudnn_8_6.dev ,cudaPackages_10.cudnn_8_6.lib ,cudaPackages_10.cudnn_8_6.static)
- cudaPackages_12.cudatoolkit
- cudaPackages_12.cudatoolkit.doc
- cudaPackages_12.cudatoolkit.lib
- dcgm
- gpu-burn
- gwe
- katagoTensorRT
- librealsenseWithCuda
- librealsenseWithCuda.dev
- nvtop
- nvtop-nvidia
- prometheus-dcgm-exporter
- python310Packages.jaxlibWithCuda
- python310Packages.jaxlibWithCuda.dist
- python310Packages.numbaWithCuda
- python310Packages.numbaWithCuda.dist
- python310Packages.pycuda
- python310Packages.pycuda.dist
- python310Packages.pynvml
- python310Packages.pynvml.dist
- python310Packages.pyrealsense2WithCuda
- python310Packages.pyrealsense2WithCuda.dev
- python310Packages.tensorflowWithCuda
- python310Packages.tensorflowWithCuda.dist
- python311Packages.jaxlibWithCuda
- python311Packages.jaxlibWithCuda.dist
- python311Packages.numbaWithCuda
- python311Packages.numbaWithCuda.dist
- python311Packages.pycuda
- python311Packages.pycuda.dist
- python311Packages.pynvml
- python311Packages.pynvml.dist
- python311Packages.pyrealsense2WithCuda
- python311Packages.pyrealsense2WithCuda.dev
- python311Packages.tensorflowWithCuda
- python311Packages.tensorflowWithCuda.dist
- xgboostWithCuda
- xpraWithNvenc
- xpraWithNvenc.dist

### Non-CUDA
```console
PR=273048; \
SYSTEM="x86_64-linux"; \
CUDA_SUPPORT="false"; \
CUDA_CAPABILITIES='[]'; \
nixpkgs-review pr "$PR" \
  --system "$SYSTEM" \
  --no-shell \
  --checkout commit \
  --allow aliases \
  --build-args "--max-jobs 1" \
  --extra-nixpkgs-config "{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = ${CUDA_SUPPORT:-false};
    cudaCapabilities = ${CUDA_CAPABILITIES:-[]};
  }"
```
Result of `nixpkgs-review pr 273048 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = false;
    cudaCapabilities = [];
  }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  49 packages marked as broken and skipped:

- caffeWithCuda
- caffeWithCuda.bin
- cudaPackages_10.nccl-tests
- cudaPackages_10.tensorrt
- cudaPackages_10.tensorrt.bin
- cudaPackages_10.tensorrt.dev
- cudaPackages_10.tensorrt.lib
- cudaPackages_10.tensorrt.python
- cudaPackages_10.tensorrt.sample
- cudaPackages_10.tensorrt.static
- cudaPackages_10.tensorrt_8_0
- cudaPackages_10.tensorrt_8_0.bin
- cudaPackages_10.tensorrt_8_0.dev
- cudaPackages_10.tensorrt_8_0.lib
- cudaPackages_10.tensorrt_8_0.python
- cudaPackages_10.tensorrt_8_0.sample
- cudaPackages_10.tensorrt_8_0.static
- cudaPackages_10.tensorrt_8_2
- cudaPackages_10.tensorrt_8_2.bin
- cudaPackages_10.tensorrt_8_2.dev
- cudaPackages_10.tensorrt_8_2.lib
- cudaPackages_10.tensorrt_8_2.python
- cudaPackages_10.tensorrt_8_2.sample
- cudaPackages_10.tensorrt_8_2.static
- cudaPackages_10.tensorrt_8_4
- cudaPackages_10.tensorrt_8_4.bin
- cudaPackages_10.tensorrt_8_4.dev
- cudaPackages_10.tensorrt_8_4.lib
- cudaPackages_10.tensorrt_8_4.python
- cudaPackages_10.tensorrt_8_4.sample
- cudaPackages_10.tensorrt_8_4.static
- cudaPackages_10.tensorrt_8_5
- cudaPackages_10.tensorrt_8_5.bin
- cudaPackages_10.tensorrt_8_5.dev
- cudaPackages_10.tensorrt_8_5.lib
- cudaPackages_10.tensorrt_8_5.python
- cudaPackages_10.tensorrt_8_5.sample
- cudaPackages_10.tensorrt_8_5.static
- python310Packages.caffe
- python310Packages.caffe.bin
- python310Packages.caffeWithCuda
- python310Packages.caffeWithCuda.bin
- python310Packages.theanoWithCuda
- python310Packages.theanoWithCuda.dist
- python311Packages.caffeWithCuda
- python311Packages.caffeWithCuda.bin
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist
- truecrack-cuda

  20 packages failed to build:

- colmapWithCuda
- cudaPackages_10.cuda-samples
- cudaPackages_10.cudnn_7_6 (cudaPackages_10.cudnn_7_6.dev ,cudaPackages_10.cudnn_7_6.lib ,cudaPackages_10.cudnn_7_6.static)
- cudaPackages_10.cutensor (cudaPackages_10.cutensor.dev ,cudaPackages_10.cutensor.lib ,cudaPackages_10.cutensor.static ,cudaPackages_10.cutensor_1_7 ,cudaPackages_10.cutensor_1_7.dev ,cudaPackages_10.cutensor_1_7.lib ,cudaPackages_10.cutensor_1_7.static)
- cudaPackages_10.cutensor_1_3 (cudaPackages_10.cutensor_1_3.dev ,cudaPackages_10.cutensor_1_3.lib ,cudaPackages_10.cutensor_1_3.static)
- cudaPackages_10.cutensor_1_4 (cudaPackages_10.cutensor_1_4.dev ,cudaPackages_10.cutensor_1_4.lib ,cudaPackages_10.cutensor_1_4.static)
- cudaPackages_10.cutensor_1_5 (cudaPackages_10.cutensor_1_5.dev ,cudaPackages_10.cutensor_1_5.lib ,cudaPackages_10.cutensor_1_5.static)
- cudaPackages_10.cutensor_1_6 (cudaPackages_10.cutensor_1_6.dev ,cudaPackages_10.cutensor_1_6.lib ,cudaPackages_10.cutensor_1_6.static)
- cudaPackages_10.nccl
- cudaPackages_10.nccl.dev
- cudaPackages_12.cuda-samples
- katagoWithCuda
- python310Packages.lightgbm
- python310Packages.lightgbm.dist
- python310Packages.shap
- python310Packages.shap.dist
- python311Packages.lightgbm
- python311Packages.lightgbm.dist
- python311Packages.shap
- python311Packages.shap.dist

  58 packages built:

- caffe
- caffe.bin
- cudaPackages.cuda-samples (cudaPackagesGoogle.cuda-samples ,cudaPackages_11.cuda-samples)
- cudatoolkit (cudaPackages.cudatoolkit ,cudatoolkit_11)
- cudatoolkit.doc (cudaPackages.cudatoolkit.doc ,cudatoolkit_11.doc)
- cudatoolkit.lib (cudaPackages.cudatoolkit.lib ,cudatoolkit_11.lib)
- cudaPackages_10.cudatoolkit
- cudaPackages_10.cudatoolkit.doc
- cudaPackages_10.cudatoolkit.lib
- cudaPackages_10.cudnn (cudaPackages_10.cudnn.dev ,cudaPackages_10.cudnn.lib ,cudaPackages_10.cudnn.static ,cudaPackages_10.cudnn_8_7 ,cudaPackages_10.cudnn_8_7.dev ,cudaPackages_10.cudnn_8_7.lib ,cudaPackages_10.cudnn_8_7.static)
- cudaPackages_10.cudnn_8_0 (cudaPackages_10.cudnn_8_0.dev ,cudaPackages_10.cudnn_8_0.lib ,cudaPackages_10.cudnn_8_0.static)
- cudaPackages_10.cudnn_8_1 (cudaPackages_10.cudnn_8_1.dev ,cudaPackages_10.cudnn_8_1.lib ,cudaPackages_10.cudnn_8_1.static)
- cudaPackages_10.cudnn_8_2 (cudaPackages_10.cudnn_8_2.dev ,cudaPackages_10.cudnn_8_2.lib ,cudaPackages_10.cudnn_8_2.static)
- cudaPackages_10.cudnn_8_3 (cudaPackages_10.cudnn_8_3.dev ,cudaPackages_10.cudnn_8_3.lib ,cudaPackages_10.cudnn_8_3.static)
- cudaPackages_10.cudnn_8_4 (cudaPackages_10.cudnn_8_4.dev ,cudaPackages_10.cudnn_8_4.lib ,cudaPackages_10.cudnn_8_4.static)
- cudaPackages_10.cudnn_8_5 (cudaPackages_10.cudnn_8_5.dev ,cudaPackages_10.cudnn_8_5.lib ,cudaPackages_10.cudnn_8_5.static)
- cudaPackages_10.cudnn_8_6 (cudaPackages_10.cudnn_8_6.dev ,cudaPackages_10.cudnn_8_6.lib ,cudaPackages_10.cudnn_8_6.static)
- cudaPackages_12.cudatoolkit
- cudaPackages_12.cudatoolkit.doc
- cudaPackages_12.cudatoolkit.lib
- dcgm
- gpu-burn
- gwe
- katagoTensorRT
- librealsenseWithCuda
- librealsenseWithCuda.dev
- nvtop
- nvtop-nvidia
- prometheus-dcgm-exporter
- python310Packages.jaxlibWithCuda
- python310Packages.jaxlibWithCuda.dist
- python310Packages.numbaWithCuda
- python310Packages.numbaWithCuda.dist
- python310Packages.pycuda
- python310Packages.pycuda.dist
- python310Packages.pynvml
- python310Packages.pynvml.dist
- python310Packages.pyrealsense2WithCuda
- python310Packages.pyrealsense2WithCuda.dev
- python310Packages.tensorflowWithCuda
- python310Packages.tensorflowWithCuda.dist
- python311Packages.caffe
- python311Packages.caffe.bin
- python311Packages.jaxlibWithCuda
- python311Packages.jaxlibWithCuda.dist
- python311Packages.numbaWithCuda
- python311Packages.numbaWithCuda.dist
- python311Packages.pycuda
- python311Packages.pycuda.dist
- python311Packages.pynvml
- python311Packages.pynvml.dist
- python311Packages.pyrealsense2WithCuda
- python311Packages.pyrealsense2WithCuda.dev
- python311Packages.tensorflowWithCuda
- python311Packages.tensorflowWithCuda.dist
- xgboostWithCuda
- xpraWithNvenc
- xpraWithNvenc.dist
