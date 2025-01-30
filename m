From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-compute-runtime-legacy1: Fix typos and documentation
Date: Thu, 30 Jan 2025 21:13:01 +0000
Message-ID: <378076.rc1936305248@nixpkgs.nixlore.dev>
In-Reply-To: <378076.patch.35745c79849f@nixpkgs.nixlore.dev>
References: <378076@nixpkgs.nixlore.dev> <378076.patch.35745c79849f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378076#discussion_r1936305248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-compute-runtime/package.nix b/pkgs/by-name/in/intel-compute-runtime/package.nix
> @@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with lib; {
> -    description = "Intel Graphics Compute Runtime for OpenCL. Replaces Beignet for Gen8 (Broadwell) and beyond";
> +    description = "Intel Graphics Compute Runtime for OpenCL, supporting 12th Gen and newer. Replaces Beignet";

```suggestion
    description = "Intel Graphics Compute Runtime oneAPI Level Zero and OpenCL, supporting 12th Gen and newer";
```
