From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{torch,torch-bin}: 2.2.2 -> 2.3.0
Date: Thu, 25 Apr 2024 14:23:10 +0000
Message-ID: <306749.rc1579568874@nixpkgs.nixlore.dev>
In-Reply-To: <306749.rc1579558218@nixpkgs.nixlore.dev>
References: <306749@nixpkgs.nixlore.dev> <306749.rc1579558218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306749#discussion_r1579568874
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/bin.nix b/pkgs/development/python-modules/torch/bin.nix
> @@ -109,7 +109,7 @@ in buildPythonPackage {
>      # torch-bin used to vendor CUDA. It still links against CUDA and MKL.
>      license = with licenses; [ bsd3 issl unfreeRedistributable ];
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> -    platforms = [ "aarch64-darwin" "aarch64-linux" "x86_64-darwin" "x86_64-linux" ];

`x86_64-darwin` has simply been discontinued.
See the _Deprecations/Releng_ section of [the changelog](https://github.com/pytorch/pytorch/releases/tag/v2.3.0).
