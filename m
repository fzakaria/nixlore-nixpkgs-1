From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Thu, 05 Jun 2025 17:07:10 +0000
Message-ID: <406740.rc2129380191@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2114820570@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2114820570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2129380191
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/generated/packages.json b/pkgs/development/cuda-modules/_cuda/db/generated/packages.json
> @@ -0,0 +1,4934 @@
> [...]
> +      "NVIDIA Proprietary": "cuda/redist/",
> +      "NVIDIA SLA": "cuda/redist/",
> +      "cuSPARSELt": "cusparselt/redist/",
> +      "cuTensor": "cutensor/redist/",
> +      "cudnn": "cudnn/redist/"
> +    },
> +    "license_path": {
> +      "CUDA Toolkit": "visual_studio_integration/LICENSE.txt",

This file is not human-maintained, it's generated and represents the contents of the fetched upstream JSONs
