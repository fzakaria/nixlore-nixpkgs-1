From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.imagededup: fix build
Date: Wed, 21 Feb 2024 20:51:40 +0000
Message-ID: <290474.rc1498296765@nixpkgs.nixlore.dev>
In-Reply-To: <290474.rc1498290299@nixpkgs.nixlore.dev>
References: <290474@nixpkgs.nixlore.dev> <290474.rc1498290299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290474#discussion_r1498296765
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imagededup/default.nix b/pkgs/development/python-modules/imagededup/default.nix
> @@ -23,50 +25,57 @@ let
> [...]
>      hash = "sha256-I6uLzVvb72GnpDuRrcrYH2Iv1/NvtJNaVpgo13iIxE4=";
>    };
>  in
>  buildPythonPackage rec {
>    pname = "imagededup";
>    version = "0.3.2";
> -  format = "setuptools";
> +  pypject = true;

Yes :see_no_evil:
