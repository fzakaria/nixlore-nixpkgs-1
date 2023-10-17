From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages: 5.7.0 -> 5.7.1
Date: Tue, 17 Oct 2023 08:20:35 +0000
Message-ID: <261578.rc1361713557@nixpkgs.nixlore.dev>
In-Reply-To: <261578.patch.6f3f5b64f2cb@nixpkgs.nixlore.dev>
References: <261578@nixpkgs.nixlore.dev> <261578.patch.6f3f5b64f2cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261578#discussion_r1361713557
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -95,8 +95,7 @@ let
>  
>      paths = with rocmPackages; [
>        rocm-core clr rccl miopen miopengemm rocrand rocblas
> -      rocsparse hipsparse rocthrust rocprim hipcub
> -      roctracer # Unfree at the moment due to hsa-amd-aqlprofile hard dependency in rocprofiler
> +      rocsparse hipsparse rocthrust rocprim hipcub roctracer

This is a minor cosmetic change since the comment is outdated now.
There should be no changes to the torch package.
