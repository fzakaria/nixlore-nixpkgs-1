From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.asn1tools: skip failing tests
Date: Fri, 14 Feb 2025 15:30:17 +0000
Message-ID: <382069.c2659630551@nixpkgs.nixlore.dev>
In-Reply-To: <382069@nixpkgs.nixlore.dev>
References: <382069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382069#issuecomment-2659630551
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 382069`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- echidna
- python313Packages.slither-analyzer
- python313Packages.slither-analyzer.dist
- python313Packages.web3
- python313Packages.web3.dist

  :white_check_mark: 36 packages built:

- asn1editor
- asn1editor.dist
- netexec
- netexec.dist
- python312Packages.aardwolf
- python312Packages.aardwolf.dist
- python312Packages.asn1tools
- python312Packages.asn1tools.dist
- python312Packages.eth-account
- python312Packages.eth-account.dist
- python312Packages.eth-keyfile
- python312Packages.eth-keyfile.dist
- python312Packages.eth-keys
- python312Packages.eth-keys.dist
- python312Packages.eth-tester
- python312Packages.eth-tester.dist
- python312Packages.py-evm
- python312Packages.py-evm.dist
- slither-analyzer (python312Packages.slither-analyzer)
- slither-analyzer.dist (python312Packages.slither-analyzer.dist)
- python312Packages.web3
- python312Packages.web3.dist
- python313Packages.aardwolf
- python313Packages.aardwolf.dist
- python313Packages.asn1tools
- python313Packages.asn1tools.dist
- python313Packages.eth-account
- python313Packages.eth-account.dist
- python313Packages.eth-keyfile
- python313Packages.eth-keyfile.dist
- python313Packages.eth-keys
- python313Packages.eth-keys.dist
- python313Packages.eth-tester
- python313Packages.eth-tester.dist
- python313Packages.py-evm
- python313Packages.py-evm.dist

---
### `aarch64-linux`

  :x: 1 package failed to build:

- echidna

  :white_check_mark: 40 packages built:

- asn1editor
- asn1editor.dist
- netexec
- netexec.dist
- python312Packages.aardwolf
- python312Packages.aardwolf.dist
- python312Packages.asn1tools
- python312Packages.asn1tools.dist
- python312Packages.eth-account
- python312Packages.eth-account.dist
- python312Packages.eth-keyfile
- python312Packages.eth-keyfile.dist
- python312Packages.eth-keys
- python312Packages.eth-keys.dist
- python312Packages.eth-tester
- python312Packages.eth-tester.dist
- python312Packages.py-evm
- python312Packages.py-evm.dist
- slither-analyzer (python312Packages.slither-analyzer)
- slither-analyzer.dist (python312Packages.slither-analyzer.dist)
- python312Packages.web3
- python312Packages.web3.dist
- python313Packages.aardwolf
- python313Packages.aardwolf.dist
- python313Packages.asn1tools
- python313Packages.asn1tools.dist
- python313Packages.eth-account
- python313Packages.eth-account.dist
- python313Packages.eth-keyfile
- python313Packages.eth-keyfile.dist
- python313Packages.eth-keys
- python313Packages.eth-keys.dist
- python313Packages.eth-tester
- python313Packages.eth-tester.dist
- python313Packages.py-evm
- python313Packages.py-evm.dist
- python313Packages.slither-analyzer
- python313Packages.slither-analyzer.dist
- python313Packages.web3
- python313Packages.web3.dist

---
### `x86_64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- netexec
- netexec.dist

  :x: 9 packages failed to build:

- echidna
- python313Packages.eth-tester
- python313Packages.eth-tester.dist
- python313Packages.py-evm
- python313Packages.py-evm.dist
- python313Packages.slither-analyzer
- python313Packages.slither-analyzer.dist
- python313Packages.web3
- python313Packages.web3.dist

  :white_check_mark: 30 packages built:

- asn1editor
- asn1editor.dist
- python312Packages.aardwolf
- python312Packages.aardwolf.dist
- python312Packages.asn1tools
- python312Packages.asn1tools.dist
- python312Packages.eth-account
- python312Packages.eth-account.dist
- python312Packages.eth-keyfile
- python312Packages.eth-keyfile.dist
- python312Packages.eth-keys
- python312Packages.eth-keys.dist
- python312Packages.eth-tester
- python312Packages.eth-tester.dist
- python312Packages.py-evm
- python312Packages.py-evm.dist
- slither-analyzer (python312Packages.slither-analyzer)
- slither-analyzer.dist (python312Packages.slither-analyzer.dist)
- python312Packages.web3
- python312Packages.web3.dist
- python313Packages.aardwolf
- python313Packages.aardwolf.dist
- python313Packages.asn1tools
- python313Packages.asn1tools.dist
- python313Packages.eth-account
- python313Packages.eth-account.dist
- python313Packages.eth-keyfile
- python313Packages.eth-keyfile.dist
- python313Packages.eth-keys
- python313Packages.eth-keys.dist

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- netexec
- netexec.dist

  :x: 1 package failed to build:

- echidna

  :white_check_mark: 38 packages built:

- asn1editor
- asn1editor.dist
- python312Packages.aardwolf
- python312Packages.aardwolf.dist
- python312Packages.asn1tools
- python312Packages.asn1tools.dist
- python312Packages.eth-account
- python312Packages.eth-account.dist
- python312Packages.eth-keyfile
- python312Packages.eth-keyfile.dist
- python312Packages.eth-keys
- python312Packages.eth-keys.dist
- python312Packages.eth-tester
- python312Packages.eth-tester.dist
- python312Packages.py-evm
- python312Packages.py-evm.dist
- slither-analyzer (python312Packages.slither-analyzer)
- slither-analyzer.dist (python312Packages.slither-analyzer.dist)
- python312Packages.web3
- python312Packages.web3.dist
- python313Packages.aardwolf
- python313Packages.aardwolf.dist
- python313Packages.asn1tools
- python313Packages.asn1tools.dist
- python313Packages.eth-account
- python313Packages.eth-account.dist
- python313Packages.eth-keyfile
- python313Packages.eth-keyfile.dist
- python313Packages.eth-keys
- python313Packages.eth-keys.dist
- python313Packages.eth-tester
- python313Packages.eth-tester.dist
- python313Packages.py-evm
- python313Packages.py-evm.dist
- python313Packages.slither-analyzer
- python313Packages.slither-analyzer.dist
- python313Packages.web3
- python313Packages.web3.dist
