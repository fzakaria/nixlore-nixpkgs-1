From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.tensorflow-bin: Use CUDA 12, add Jetson support
Date: Fri, 16 Aug 2024 09:13:09 +0000
Message-ID: <334996.rc1719581245@nixpkgs.nixlore.dev>
In-Reply-To: <334996.patch.4aa67c9517ce@nixpkgs.nixlore.dev>
References: <334996@nixpkgs.nixlore.dev> <334996.patch.4aa67c9517ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334996#discussion_r1719581245
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15392,7 +15392,7 @@ self: super: with self; {
>    tensorflow-bin = callPackage ../development/python-modules/tensorflow/bin.nix {
>      inherit (pkgs.config) cudaSupport;
>      # https://www.tensorflow.org/install/source#gpu
> -    cudaPackages = pkgs.cudaPackages_11;
> +    cudaPackages = pkgs.cudaPackages_12;

can we drop this as `cudaPackages` is `cudaPackges_12` ?
