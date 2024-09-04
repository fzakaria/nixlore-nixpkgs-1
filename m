From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: misc cleanups; fix CUDA build
Date: Wed, 04 Sep 2024 23:39:04 +0000
Message-ID: <339619.rc1744622459@nixpkgs.nixlore.dev>
In-Reply-To: <339619.rc1744617600@nixpkgs.nixlore.dev>
References: <339619@nixpkgs.nixlore.dev> <339619.rc1744617600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339619#discussion_r1744622459
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -304,192 +308,196 @@ effectiveStdenv.mkDerivation {
> [...]
> +    (cmakeBool "OPENCV_ENABLE_PKG_CONFIG" true)
> +    (cmakeBool "WITH_IPP" enableIpp)
> +    (cmakeBool "WITH_TIFF" enableTIFF)
> +    (cmakeBool "WITH_WEBP" enableWebP)
> +    (cmakeBool "WITH_JPEG" enableJPEG)
> +    (cmakeBool "WITH_PNG" enablePNG)
> +    (cmakeBool "WITH_OPENEXR" enableEXR)
> +    (cmakeBool "WITH_OPENJPEG" enableJPEG2000)

I really need to get better about making stacked PRs, sorry about that :l

I'd also like a shirt with something like "Nixpkgs? More like *Nitspkgs*!"
