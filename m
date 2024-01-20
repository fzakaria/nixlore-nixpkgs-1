From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ffmpeg: some clean-up
Date: Sat, 20 Jan 2024 17:02:12 +0000
Message-ID: <282338.rc1460549598@nixpkgs.nixlore.dev>
In-Reply-To: <282338.patch.c819f1aef8af@nixpkgs.nixlore.dev>
References: <282338@nixpkgs.nixlore.dev> <282338.patch.c819f1aef8af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282338#discussion_r1460549598
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -447,57 +454,34 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      (enableFeature withCuda "cuda")
>      (enableFeature withCudaLLVM "cuda-llvm")
>      (enableFeature withDav1d "libdav1d")
> -    (enableFeature withFdkAac "libfdk-aac")
> -    "--disable-libflite" # Force disable until a solution is found
> +    (enableFeature withDc1394 "libdc1394")
> +    (enableFeature withDrm "libdrm")
> +    (enableFeature withFdkAac "libfdk-aac")# Force disable until a solution is found

```suggestion
    (enableFeature withFdkAac "libfdk-aac")
```
