From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ffmpeg: some clean-up
Date: Fri, 02 Feb 2024 09:07:41 +0000
Message-ID: <282338.rc1475766189@nixpkgs.nixlore.dev>
In-Reply-To: <282338.rc1460550074@nixpkgs.nixlore.dev>
References: <282338@nixpkgs.nixlore.dev> <282338.rc1460550074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282338#discussion_r1475766189
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -447,57 +454,34 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (enableFeature withBs2b "libbs2b")
>      (enableFeature withBzlib "bzlib")
>      (enableFeature withCelt "libcelt")
>      (enableFeature withCuda "cuda")
>      (enableFeature withCudaLLVM "cuda-llvm")
>      (enableFeature withDav1d "libdav1d")
> -    (enableFeature withFdkAac "libfdk-aac")
> -    "--disable-libflite" # Force disable until a solution is found

turned it into an withFlite options
