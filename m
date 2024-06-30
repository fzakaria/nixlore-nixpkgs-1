From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: init at 0.1.18
Date: Sun, 30 Jun 2024 21:20:45 +0000
Message-ID: <319008.rc1660310426@nixpkgs.nixlore.dev>
In-Reply-To: <319008.rc1660189630@nixpkgs.nixlore.dev>
References: <319008@nixpkgs.nixlore.dev> <319008.rc1660189630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319008#discussion_r1660310426
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mistral-rs/package.nix b/pkgs/by-name/mi/mistral-rs/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +
> +      RUSTONIG_SYSTEM_LIBONIG = true;
> +    }
> +    // (lib.optionalAttrs cudaAccel {
> +      CUDA_COMPUTE_CAP = cudaCapability';
> +
> +      # Apparently, cudart is enough: No need to provide the entire cudaPackages.cudatoolkit derivation.
> +      CUDA_TOOLKIT_ROOT_DIR = cudaPackages.cuda_cudart;

Done
