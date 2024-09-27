From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Fri, 27 Sep 2024 04:14:03 +0000
Message-ID: <342749.rc1777984635@nixpkgs.nixlore.dev>
In-Reply-To: <342749.patch.852771e1d7f7@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev> <342749.patch.852771e1d7f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749#discussion_r1777984635
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-evm/default.nix b/pkgs/development/python-modules/py-evm/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  # json-fixtures require fixture submodule and execution spec
> +  disabledTestPaths = [ "tests/json-fixtures" ];
> +
> +  pythonImportsCheck = [ "eth" ];
> +
> +  meta = {
> +    description = "A Python implementation of the Ethereum Virtual Machine.";

```suggestion
    description = "Python implementation of the Ethereum Virtual Machine";
```
