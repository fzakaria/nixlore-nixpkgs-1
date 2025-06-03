From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 23:04:48 +0000
Message-ID: <406740.rc2125084308@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2114822167@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2114822167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2125084308
X-GitHub-Login: SomeoneSerge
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

Needs to be changed in `_cuda/db/bootstrap` instead
