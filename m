From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bip32: init at 3.4
Date: Sun, 29 Oct 2023 16:54:14 +0000
Message-ID: <263636.rc1375472800@nixpkgs.nixlore.dev>
In-Reply-To: <263636@nixpkgs.nixlore.dev>
References: <263636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263636#discussion_r1375472800
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-bip32/default.nix b/pkgs/development/python-modules/python-bip32/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, base58
> +, coincurve
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "python-bip32";
> +  version = "3.4";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
Could you please use `pyproject = true` instead?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
