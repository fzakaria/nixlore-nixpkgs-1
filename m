From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Thu, 29 May 2025 22:07:57 +0000
Message-ID: <406740.rc2114822167@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.72ed55c84f7e@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.72ed55c84f7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2114822167
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/generated/packages.json b/pkgs/development/cuda-modules/_cuda/db/generated/packages.json
> @@ -0,0 +1,4934 @@
> [...]
> +      "libnvvm_samples": "NVVM library samples",
> +      "nsight_compute": "Nsight Compute",
> +      "nsight_nvtx": "Nsight NVTX",
> +      "nsight_systems": "Nsight Systems",
> +      "nsight_vse": "Nsight Visual Studio Edition (VSE)",
> +      "nvidia_driver": "NVIDIA Linux Driver",
> +      "nvidia_fs": "NVIDIA filesystem",
> +      "tensorrt": "tensorrt",

```suggestion
      "tensorrt": "TensorRT",
```
