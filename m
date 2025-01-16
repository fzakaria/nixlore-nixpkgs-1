From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Thu, 16 Jan 2025 10:20:52 +0000
Message-ID: <373563.rc1918197404@nixpkgs.nixlore.dev>
In-Reply-To: <373563.patch.30acf4b8f0db@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.patch.30acf4b8f0db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1918197404
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-bloom/default.nix b/pkgs/development/python-modules/eth-bloom/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    # not testable in nix build
> +    "test_install_local_wheel"
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/ethereum/eth-bloom/blob/v${version}/CHANGELOG.rst";
> +    description = "Implementation of the Ethereum bloom filter";
> +    homepage = "https://github.com/ethereum/eth-bloom";

```suggestion
    description = "Implementation of the Ethereum bloom filter";
    homepage = "https://github.com/ethereum/eth-bloom";
    changelog = "https://github.com/ethereum/eth-bloom/blob/v${version}/CHANGELOG.rst";
```
