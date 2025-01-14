From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Tue, 14 Jan 2025 10:32:18 +0000
Message-ID: <373563.rc1914593955@nixpkgs.nixlore.dev>
In-Reply-To: <373563.patch.956ce9ad733d@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.patch.956ce9ad733d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1914593955
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trie/default.nix b/pkgs/development/python-modules/trie/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ];
> +  disabledTestPaths = [ "tests/core/test_iter.py" ];
> +
> +  pythonImportsCheck = [ "trie" ];
> +
> +  meta = with lib; {
> +    description = "Python library which implements the Ethereum Trie structure";
> +    homepage = "https://github.com/ethereum/py-trie";

```suggestion
    homepage = "https://github.com/ethereum/py-trie";
    changelog = "https://github.com/ethereum/py-trie/blob/v${version}/CHANGELOG.rst";
```
