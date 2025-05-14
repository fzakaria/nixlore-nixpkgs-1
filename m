From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Wed, 14 May 2025 07:42:52 +0000
Message-ID: <406531.rc2088287377@nixpkgs.nixlore.dev>
In-Reply-To: <406531.rc2087677212@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev> <406531.rc2087677212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#discussion_r2088287377
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -17,7 +17,7 @@
>    cublasSupport ? config.cudaSupport,
>    # You can find a full list here: https://arnon.dk/matching-sm-architectures-arch-and-gencode-for-various-nvidia-cards/
>    # For example if you're on an RTX 3060 that means you're using "Ampere" and you need to pass "sm_86"
> -  cudaArches ? cudaPackages.flags.realArches or [ ],
> +  cudaArches ? cudaPackages.flags.realArchs or [ ],

Will do
