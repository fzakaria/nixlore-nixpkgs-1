From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Sun, 19 Jan 2025 00:32:51 +0000
Message-ID: <373563.rc1921297797@nixpkgs.nixlore.dev>
In-Reply-To: <373563.patch.16b5545f9f51@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.patch.16b5545f9f51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1921297797
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-typing/default.nix b/pkgs/development/python-modules/eth-typing/default.nix
> @@ -1,40 +1,48 @@
> [...]
> +    # side-effect: runs pip online check and is blocked by sandbox
> +    "test_install_local_wheel"
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/ethereum/eth-typing/blob/v${version}/docs/release_notes.rst";
>      description = "Common type annotations for Ethereum Python packages";
>      homepage = "https://github.com/ethereum/eth-typing";

```suggestion
    description = "Common type annotations for Ethereum Python packages";
    homepage = "https://github.com/ethereum/eth-typing";
    changelog = "https://github.com/ethereum/eth-typing/blob/v${version}/docs/release_notes.rst";
```
