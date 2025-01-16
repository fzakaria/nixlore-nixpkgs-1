From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Thu, 16 Jan 2025 10:22:08 +0000
Message-ID: <373563.rc1918198965@nixpkgs.nixlore.dev>
In-Reply-To: <373563.patch.933ec3144359@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.patch.933ec3144359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1918198965
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-tester/default.nix b/pkgs/development/python-modules/eth-tester/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "eth_tester" ];
> +
> +  meta = {
> +    changelog = "https://github.com/ethereum/eth-tester/blob/v${version}/CHANGELOG.rst";
> +    description = "Tool suite for testing ethereum applications";
> +    homepage = "https://github.com/ethereum/eth-tester";

```suggestion
    description = "Tool suite for testing ethereum applications";
    homepage = "https://github.com/ethereum/eth-tester";
    changelog = "https://github.com/ethereum/eth-tester/blob/v${version}/CHANGELOG.rst";
```
