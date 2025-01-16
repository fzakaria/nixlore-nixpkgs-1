From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Thu, 16 Jan 2025 10:28:51 +0000
Message-ID: <373563.rc1918208666@nixpkgs.nixlore.dev>
In-Reply-To: <373563.patch.956ce9ad733d@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.patch.956ce9ad733d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1918208666
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trie/default.nix b/pkgs/development/python-modules/trie/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    hypothesis
> +    pytestCheckHook
> +    pytest-xdist
> +  ] ++ eth-hash.optional-dependencies.pycryptodome;
> +
> +  # some core tests require fixture submodule and execution spec
> +  disabledTests = [
> +    "test_fixtures_exist"

```suggestion
  disabledTests = [
    # some core tests require fixture submodule and execution spec
    "test_fixtures_exist"
```
