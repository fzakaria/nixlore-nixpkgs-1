From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.result: 0.16.1 -> 0.17.0
Date: Mon, 03 Jun 2024 15:02:48 +0000
Message-ID: <316909.rc1624617013@nixpkgs.nixlore.dev>
In-Reply-To: <316909.patch.52ec0675e746@nixpkgs.nixlore.dev>
References: <316909@nixpkgs.nixlore.dev> <316909.patch.52ec0675e746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316909#discussion_r1624617013
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/result/default.nix b/pkgs/development/python-modules/result/default.nix
> @@ -9,14 +9,14 @@
>  
>  buildPythonPackage rec {
>    pname = "result";
> -  version = "0.16.1";
> +  version = "0.17.0";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
Could you replace deprecated `format = "setuptools"` with `pyproject = true;` and add `build-system` to prevent legacy build?
https://nixos.org/manual/nixpkgs/unstable/#buildpythonpackage-parameters
