From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Fri, 27 Sep 2024 04:16:51 +0000
Message-ID: <342749.rc1777986031@nixpkgs.nixlore.dev>
In-Reply-To: <342749.patch.76e9ed6522c5@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev> <342749.patch.76e9ed6522c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749#discussion_r1777986031
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trie/default.nix b/pkgs/development/python-modules/trie/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  # some core tests require fixture submodule and execution spec
> +  disabledTests = [ "test_fixtures_exist" ];
> +  disabledTestPaths = [ "tests/core/test_iter.py" ];
> +
> +  pythonImportsCheck = [ "trie" ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
Please link to https://github.com/ethereum/py-trie/blob/main/CHANGELOG.rst
