From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{torch,torch-bin}: 2.1.1 -> 2.2.0
Date: Thu, 08 Feb 2024 10:46:17 +0000
Message-ID: <285249.c1933808206@nixpkgs.nixlore.dev>
In-Reply-To: <285249@nixpkgs.nixlore.dev>
References: <285249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285249#issuecomment-1933808206
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now the issue with `torch-bin` remains.

```
auto-patchelf: 20 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libcudart.so.12 wanted by /nix/store/gsk74ydbfm25vda3wr27n513p3xck7cs-python3.11-torch-2.2.0/lib/python3.11/site-packages/torch/lib/libtorch_python.so
error: auto-patchelf could not satisfy dependency libcudnn.so.8 wanted by /nix/store/gsk74ydbfm25vda3wr27n513p3xck7cs-python3.11-torch-2.2.0/lib/python3.11/site-packages/torch/lib/libtorch_python.so
warn: auto-patchelf ignoring missing libcuda.so.1 wanted by /nix/store/gsk74ydbfm25vda3wr27n513p3xck7cs-python3.11-torch-2.2.0/lib/python3.11/site-packages/torch/lib/libcaffe2_nvrtc.so
error: auto-patchelf could not satisfy dependency libnvrtc.so.12 wanted by /nix/store/gsk74ydbfm25vda3wr27n513p3xck7cs-python3.11-torch-2.2.0/lib/python3.11/site-packages/torch/lib/libcaffe2_nvrtc.so
error: auto-patchelf could not satisfy dependency libcudart.so.12 wanted by /nix/store/gsk74ydbfm25vda3wr27n513p3xck7cs-python3.11-torch-2.2.0/lib/python3.11/site-packages/torch/lib/libtorch_cuda.so
error: auto-patchelf could not satisfy dependency libcusparse.so.12 wanted by /nix/store/gsk74ydbfm25vda3wr27n513p3xck7cs-python3.11-torch-2.2.0/lib/python3.11/site-packages/torch/lib/libtorch_cuda.so
error: auto-patchelf could not satisfy dependency libcufft.so.11 wanted by /nix/store/gsk74ydbfm25vda3wr27n513p3xck7cs-python3.11-torch-2.2.0/lib/python3.11/site-packages/torch/lib/libtorch_cuda.so
error: auto-patchelf could not satisfy dependency libcurand.so.10 wanted by /nix/store/gsk74ydbfm25vda3wr27n513p3xck7cs-python3.11-torch-2.2.0/lib/python3.11/site-packages/torch/lib/libtorch_cuda.so
error: auto-patchelf could not satisfy dependency libcublas.so.12 wanted by /nix/store/gsk74ydbfm25vda3wr27n513p3xck7cs-python3.11-torch-2.2.0/lib/python3.11/site-packages/torch/lib/libtorch_cuda.so
error: auto-patchelf could not satisfy dependency libcublasLt.so.12 wanted by /nix/store/gsk74ydbfm25vda3wr27n513p3xck7cs-python3.11-torch-2.2.0/lib/python3.11/site-packages/torch/lib/libtorch_cuda.so
error: auto-patchelf could not satisfy dependency libcudnn.so.8 wanted by /nix/store/gsk74ydbfm25vda3wr27n513p3xck7cs-python3.11-torch-2.2.0/lib/python3.11/site-packages/torch/lib/libtorch_cuda.so
error: auto-patchelf could not satisfy dependency libnccl.so.2 wanted by /nix/store/gsk74ydbfm25vda3wr27n513p3xck7cs-python3.11-torch-2.2.0/lib/python3.11/site-packages/torch/lib/libtorch_cuda.so
error: auto-patchelf could not satisfy dependency libcusolver.so.11 wanted by /nix/store/gsk74ydbfm25vda3wr27n513p3xck7cs-python3.11-torch-2.2.0/lib/python3.11/site-packages/torch/lib/libtorch_cuda_linalg.so
error: auto-patchelf could not satisfy dependency libcudart.so.12 wanted by /nix/store/gsk74ydbfm25vda3wr27n513p3xck7cs-python3.11-torch-2.2.0/lib/python3.11/site-packages/torch/lib/libtorch_cuda_linalg.so
error: auto-patchelf could not satisfy dependency libcublas.so.12 wanted by /nix/store/gsk74ydbfm25vda3wr27n513p3xck7cs-python3.11-torch-2.2.0/lib/python3.11/site-packages/torch/lib/libtorch_cuda_linalg.so
error: auto-patchelf could not satisfy dependency libcusparse.so.12 wanted by /nix/store/gsk74ydbfm25vda3wr27n513p3xck7cs-python3.11-torch-2.2.0/lib/python3.11/site-packages/torch/lib/libtorch_cuda_linalg.so
error: auto-patchelf could not satisfy dependency libcupti.so.12 wanted by /nix/store/gsk74ydbfm25vda3wr27n513p3xck7cs-python3.11-torch-2.2.0/lib/python3.11/site-packages/torch/lib/libtorch_cpu.so
error: auto-patchelf could not satisfy dependency libcudart.so.12 wanted by /nix/store/gsk74ydbfm25vda3wr27n513p3xck7cs-python3.11-torch-2.2.0/lib/python3.11/site-packages/torch/lib/libtorch_cpu.so
error: auto-patchelf could not satisfy dependency libcudart.so.12 wanted by /nix/store/gsk74ydbfm25vda3wr27n513p3xck7cs-python3.11-torch-2.2.0/lib/python3.11/site-packages/torch/lib/libc10_cuda.so
error: auto-patchelf could not satisfy dependency libcudart.so.12 wanted by /nix/store/gsk74ydbfm25vda3wr27n513p3xck7cs-python3.11-torch-2.2.0/lib/python3.11/site-packages/torch/lib/libtorch_global_deps.so
auto-patchelf failed to find all the required dependencies.
```
