From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-compute-runtime-legacy1: Fix typos and documentation
Date: Fri, 31 Jan 2025 17:32:01 +0000
Message-ID: <378076.rc1937652193@nixpkgs.nixlore.dev>
In-Reply-To: <378076.rc1936305491@nixpkgs.nixlore.dev>
References: <378076@nixpkgs.nixlore.dev> <378076.rc1936305491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378076#discussion_r1937652193
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix b/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix
> @@ -80,7 +80,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    meta = with lib; {
> -    description = "Intel Graphics Compute Runtime for OpenCL with support for Gen8, Gen9 and Gen11 GPUs.d";
> +    description = "Intel Graphics Compute Runtime for OpenCL with support for Gen8, Gen9 and Gen11 GPUs";

Intel nominally does not have a "Gen10" iGPU. The CPU generations do not match iGPU generations exactly.

https://en.wikipedia.org/wiki/List_of_Intel_graphics_processing_units
