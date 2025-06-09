From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {_cuda.extensions,pkgsCuda,pkgsForCudaArch}: init
Date: Mon, 09 Jun 2025 18:31:28 +0000
Message-ID: <406568.rc2136250113@nixpkgs.nixlore.dev>
In-Reply-To: <406568.patch.0ff3ee0540ec@nixpkgs.nixlore.dev>
References: <406568@nixpkgs.nixlore.dev> <406568.patch.0ff3ee0540ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406568#discussion_r2136250113
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -1,69 +1,125 @@
> [...]
> +
> +## Configuring CUDA package sets {#cuda-configuring-cuda-package-sets}
> +
> +CUDA package sets are created by `callPackage`.
> +
> +::: {.important}
> +The `cudaLib` and `cudaFixups` attributes are not part of the CUDA package set fixed-point, but are instead provided by `callPackage` from the top-level in the construction of the package set. As such, for changes to `cudaLib` or `cudaFixups` to take effect, they should be modified at the top-level or overridden via the package set's `override` attribute.
> +:::

Needs to be updated to refer to `_cuda`.
