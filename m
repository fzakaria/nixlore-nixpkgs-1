From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-compute-runtime-legacy1: Fix typos and documentation
Date: Fri, 31 Jan 2025 17:33:58 +0000
Message-ID: <378076.rc1937654524@nixpkgs.nixlore.dev>
In-Reply-To: <378076.patch.39aa00d470c2@nixpkgs.nixlore.dev>
References: <378076@nixpkgs.nixlore.dev> <378076.patch.39aa00d470c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378076#discussion_r1937654524
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/gpu-accel.chapter.md b/nixos/doc/manual/configuration/gpu-accel.chapter.md
> @@ -64,15 +64,15 @@ enables OpenCL support:
> [...]
>  
> -[Intel Gen8 and later
> -GPUs](https://en.wikipedia.org/wiki/List_of_Intel_graphics_processing_units#Gen8)
> +[Intel Gen12 and later GPUs](https://en.wikipedia.org/wiki/List_of_Intel_graphics_processing_units#Gen12)
>  are supported by the Intel NEO OpenCL runtime that is provided by the
> -intel-compute-runtime package. The proprietary Intel OpenCL runtime, in
> -the intel-ocl package, is an alternative for Gen7 GPUs.
> +intel-compute-runtime package. The previous generations (8,9 and 11), have been moved to the

We may want to put package names in backquotes: \`intel-compute-runtime\` etc.
