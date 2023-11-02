From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.bleach: 6.0.0 -> 6.1.0
Date: Thu, 02 Nov 2023 11:44:48 +0000
Message-ID: <264856.rc1379975734@nixpkgs.nixlore.dev>
In-Reply-To: <264856.patch.7879c7828112@nixpkgs.nixlore.dev>
References: <264856@nixpkgs.nixlore.dev> <264856.patch.7879c7828112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264856#discussion_r1379975734
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bleach/default.nix b/pkgs/development/python-modules/bleach/default.nix
> @@ -13,12 +13,12 @@
>  
>  buildPythonPackage rec {
>    pname = "bleach";
> -  version = "6.0.0";
> +  version = "6.1.0";
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
https://github.com/mozilla/bleach/blob/c04958dcb931243b10e103a2e6ecfa700b190270/setup.py#L54
