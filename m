From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn: init at 2.6.3
Date: Sun, 29 Sep 2024 18:55:28 +0000
Message-ID: <344306.rc1780117839@nixpkgs.nixlore.dev>
In-Reply-To: <344306.patch.8cef20fcdd4b@nixpkgs.nixlore.dev>
References: <344306@nixpkgs.nixlore.dev> <344306.patch.8cef20fcdd4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344306#discussion_r1780117839
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flash-attn/default.nix b/pkgs/development/python-modules/flash-attn/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +      [
> +        cuda_cudart # cuda_runtime.h, -lcudart
> +        cuda_cccl
> +        libcusparse # cusparse.h
> +        libcusolver # cusolverDn.h
> +        cuda_nvcc
> +        libcublas
> +        cutlass

nit: alphabetize
