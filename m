From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.imagededup: fix build
Date: Wed, 21 Feb 2024 20:52:56 +0000
Message-ID: <290474.rc1498297842@nixpkgs.nixlore.dev>
In-Reply-To: <290474.patch.fea248807f71@nixpkgs.nixlore.dev>
References: <290474@nixpkgs.nixlore.dev> <290474.patch.fea248807f71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290474#discussion_r1498297842
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imagededup/default.nix b/pkgs/development/python-modules/imagededup/default.nix
> @@ -23,50 +25,57 @@ let
>      hash = "sha256-msG1N42ZJ71sg3TODNVX74Dhs/j7wYWd8zLE3J0P2CU=";
>    };
>    EfficientNet = fetchurl {
> -    url = "https://download.pytorch.org/models/efficientnet_b4_rwightman-7eb33cd5.pth";
> +    url = "https://download.pytorch.org/models/efficientnet_b4_rwightman-23ab8bcd.pth";
>      hash = "sha256-I6uLzVvb72GnpDuRrcrYH2Iv1/NvtJNaVpgo13iIxE4=";

is this checksum staying the same?
