From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: enable vulkan support
Date: Sun, 10 Nov 2024 01:30:15 +0000
Message-ID: <350091.rc1835558472@nixpkgs.nixlore.dev>
In-Reply-To: <350091.rc1834893179@nixpkgs.nixlore.dev>
References: <350091@nixpkgs.nixlore.dev> <350091.rc1834893179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350091#discussion_r1835558472
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -375,6 +380,8 @@ buildPythonPackage rec {
>        (lib.cmakeFeature "CMAKE_CUDA_COMPILER_TOOLKIT_VERSION" cudaPackages.cudaVersion)
>      ];
>  
> +  USE_VULKAN = setBool vulkanSupport;

Good idea, thanks!
