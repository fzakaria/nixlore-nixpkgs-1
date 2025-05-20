From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 20 May 2025 22:15:44 +0000
Message-ID: <406740.rc2098957520@nixpkgs.nixlore.dev>
In-Reply-To: <406740.r2855697661@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.r2855697661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2098957520
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/db/static.nix b/pkgs/development/cuda-modules/db/static.nix
> @@ -0,0 +1,83 @@
> [...]
> +        };
> +      };
> +  package = {
> +    # Compensate for missing manifests
> +    pname.tensorrt = 1;
> +    license.tensorrt = lib.licenses.nvidiaProprietary.shortName;
> +  };
> +  trt_base_url = "https://developer.nvidia.com/downloads/compute/machine-learning/tensorrt/{version}/tars/";

Is there templating going on somewhere?
