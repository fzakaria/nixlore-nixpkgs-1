From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 23:00:40 +0000
Message-ID: <406740.rc2125079214@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2114820570@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2114820570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2125079214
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

The field mirrors that from the original manifests, which is why I used snake_case over camelCase. Maybe I shouldn't even be keeping it in the outputs?
