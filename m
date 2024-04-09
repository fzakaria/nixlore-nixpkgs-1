From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fw-ectool: unstable-2022-12-03 -> 0-unstable-2023-12-15, switch upstream
Date: Tue, 09 Apr 2024 19:13:41 +0000
Message-ID: <302719.rc1558165026@nixpkgs.nixlore.dev>
In-Reply-To: <302719.rc1558163407@nixpkgs.nixlore.dev>
References: <302719@nixpkgs.nixlore.dev> <302719.rc1558163407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302719#discussion_r1558165026
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fw-ectool/default.nix b/pkgs/os-specific/linux/fw-ectool/default.nix
> @@ -1,38 +1,43 @@
> [...]
> +, libusb1
> +, libftdi1
>  }:
>  
>  stdenv.mkDerivation {
>    pname = "fw-ectool";
> -  version = "unstable-2022-12-03";
> +  version = "0-unstable-2023-12-15";

Due to the new versioning scheme documented in https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-naming
