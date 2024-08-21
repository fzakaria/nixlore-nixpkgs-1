From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikit-network: init at 0.33.0
Date: Wed, 21 Aug 2024 13:03:08 +0000
Message-ID: <336136.rc1725017409@nixpkgs.nixlore.dev>
In-Reply-To: <336136.patch.df2e781e36e8@nixpkgs.nixlore.dev>
References: <336136@nixpkgs.nixlore.dev> <336136.patch.df2e781e36e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336136#discussion_r1725017409
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-network/default.nix b/pkgs/development/python-modules/scikit-network/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  dependencies = [
> +    numpy
> +    scipy
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytest

```suggestion
    pytestCheckHook
```
Please use `pytestCheckHook` instead.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook-using-pytestcheckhook
