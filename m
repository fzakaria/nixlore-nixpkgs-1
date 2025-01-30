From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-compute-runtime-legacy1: Fix typos and documentation
Date: Thu, 30 Jan 2025 21:13:17 +0000
Message-ID: <378076.rc1936305491@nixpkgs.nixlore.dev>
In-Reply-To: <378076.patch.cd6e90596def@nixpkgs.nixlore.dev>
References: <378076@nixpkgs.nixlore.dev> <378076.patch.cd6e90596def@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378076#discussion_r1936305491
X-GitHub-Login: SuperSandro2000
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

```suggestion
    description = "Intel Graphics Compute Runtime for oneAPI Level Zero and OpenCL with support for Gen8, Gen9 and Gen11 GPUs";
```
not 10th gen?
