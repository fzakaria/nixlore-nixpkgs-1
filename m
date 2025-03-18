From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cusparselt: init at 0.7.1
Date: Tue, 18 Mar 2025 07:45:43 +0000
Message-ID: <390863.rc2000394934@nixpkgs.nixlore.dev>
In-Reply-To: <390863.patch.4d308324196f@nixpkgs.nixlore.dev>
References: <390863@nixpkgs.nixlore.dev> <390863.patch.4d308324196f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390863#discussion_r2000394934
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cusparselt/extension.nix b/pkgs/development/cuda-modules/cusparselt/extension.nix
> @@ -0,0 +1,144 @@
> +# Support matrix can be found at
> +# https://docs.nvidia.com/deeplearning/cudnn/archives/cudnn-880/support-matrix/index.html
> +{
> +  cudaVersion,
> +  flags,
> +  lib,
> +  mkVersionedPackageName,
> +  stdenv,

```suggestion
  lib,
  stdenv,
  cudaVersion,
  flags,
  mkVersionedPackageName,
```
