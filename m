From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Thu, 29 May 2025 22:05:39 +0000
Message-ID: <406740.rc2114819861@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.72ed55c84f7e@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.72ed55c84f7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2114819861
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/generated/packages.json b/pkgs/development/cuda-modules/_cuda/db/generated/packages.json
> @@ -0,0 +1,4934 @@
> [...]
> +      "MIT": "driver_assistant/LICENSE.txt",
> +      "NVIDIA": "libnvsdm/LICENSE.txt",
> +      "NVIDIA Driver": "nvidia_driver/LICENSE.txt",
> +      "NVIDIA Proprietary": "imex/LICENSE.txt",
> +      "NVIDIA SLA": "nsight_vse/LICENSE.txt",
> +      "cuSPARSELt": "libcusparse_lt/LICENSE.txt",
> +      "cuTensor": "libcutensor/LICENSE.txt",
> +      "cudnn": "cudnn_samples/LICENSE.txt"

Not `cuDNN`?
