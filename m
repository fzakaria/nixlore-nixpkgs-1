From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.papis: 0.13 -> 0.14
Date: Sat, 16 Nov 2024 15:43:23 +0000
Message-ID: <354823.rc1845002952@nixpkgs.nixlore.dev>
In-Reply-To: <354823.patch.bfec9ac86589@nixpkgs.nixlore.dev>
References: <354823@nixpkgs.nixlore.dev> <354823.patch.bfec9ac86589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354823#discussion_r1845002952
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/papis/default.nix b/pkgs/development/python-modules/papis/default.nix
> @@ -24,28 +28,32 @@
> [...]
>    pname = "papis";
> -  version = "0.13";
> -  format = "setuptools";
> +  version = "0.14";
> +  pyproject = true;
>  
> -  disabled = pythonOlder "3.7";
> +  disabled = pythonOlder "3.8";

You can also just remove this line entirely. It is not that useful.
