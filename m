From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] In-kernel Rust on Linux (Optional) (2nd Attempt)
Date: Tue, 05 Dec 2023 09:53:00 +0000
Message-ID: <272029.rc1415263259@nixpkgs.nixlore.dev>
In-Reply-To: <272029.rc1414512863@nixpkgs.nixlore.dev>
References: <272029@nixpkgs.nixlore.dev> <272029.rc1414512863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272029#discussion_r1415263259
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/linux-kernel.chapter.md b/nixos/doc/manual/configuration/linux-kernel.chapter.md
> @@ -92,6 +92,24 @@ To use your custom kernel package in your NixOS configuration, set
>  boot.kernelPackages = pkgs.linuxPackagesFor yourCustomKernel;
>  ```
>  
> +## Rust
> +
> +The Linux kernel does not have Rust language support enabled by
> +default. For kernels newer than 6.6, experimental Rust support can be

Fixed!
