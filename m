From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.sphinxext-opengraph: 0.8.2 -> 0.9.0
Date: Sat, 11 Nov 2023 15:04:30 +0000
Message-ID: <266799.rc1390239676@nixpkgs.nixlore.dev>
In-Reply-To: <266799.patch.3765e9fa6785@nixpkgs.nixlore.dev>
References: <266799@nixpkgs.nixlore.dev> <266799.patch.3765e9fa6785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266799#discussion_r1390239676
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxext-opengraph/default.nix b/pkgs/development/python-modules/sphinxext-opengraph/default.nix
> @@ -11,7 +11,7 @@
>  
>  buildPythonPackage rec {
>    pname = "sphinxext-opengraph";
> -  version = "0.8.2";
> +  version = "0.9.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
https://github.com/wpilibsuite/sphinxext-opengraph/blob/fd959a790ea8146dfbffb68534cccea83c86a7e1/setup.py#L41
