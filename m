From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Fri, 20 Sep 2024 07:12:42 +0000
Message-ID: <342749.rc1768103502@nixpkgs.nixlore.dev>
In-Reply-To: <342749.patch.1eda237741f3@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev> <342749.patch.1eda237741f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749#discussion_r1768103502
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-bloom/default.nix b/pkgs/development/python-modules/eth-bloom/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    pytestCheckHook
> +    pytest-xdist
> +  ] ++ eth-hash.optional-dependencies.pycryptodome;
> +
> +  pythonImportsCheck = [ "eth_bloom" ];
> +
> +  meta = with lib; {
> +    description = "An implementation of the Ethereum bloom filter.";

```suggestion
    description = "Implementation of the Ethereum bloom filter";
```
