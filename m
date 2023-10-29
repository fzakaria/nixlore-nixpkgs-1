From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ducc0: 0.31.0 -> 0.32.0
Date: Sun, 29 Oct 2023 16:41:15 +0000
Message-ID: <264164.rc1375470807@nixpkgs.nixlore.dev>
In-Reply-To: <264164.patch.4e33273a8499@nixpkgs.nixlore.dev>
References: <264164@nixpkgs.nixlore.dev> <264164.patch.4e33273a8499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264164#discussion_r1375470807
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ducc0/default.nix b/pkgs/development/python-modules/ducc0/default.nix
> @@ -2,7 +2,7 @@
>  
>  buildPythonPackage rec {
>    pname = "ducc0";
> -  version = "0.31.0";
> +  version = "0.32.0";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
Could you please update this?
https://gitlab.mpcdf.mpg.de/mtr/ducc/-/blob/ducc0_0_32_0/pyproject.toml?ref_type=tags#L2
