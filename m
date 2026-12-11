From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blst: build portable
Date: Fri, 11 Dec 2026 20:43:23 +0000
Message-ID: <600175.c7634228490@nixpkgs.nixlore.dev>
In-Reply-To: <600175@nixpkgs.nixlore.dev>
References: <600175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600175#issuecomment-7634228490
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 600175`
Commit: [`fc1fafb3ba6a012ce4013d2eda73948766db4aee`](https://github.com/NixOS/nixpkgs/commit/fc1fafb3ba6a012ce4013d2eda73948766db4aee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fc1fafb3ba6a012ce4013d2eda73948766db4aee..pull/600175/head))
Merge: [`830efad80dbc54406fddaee1e96aaecb98e784fd`](https://github.com/NixOS/nixpkgs/commit/830efad80dbc54406fddaee1e96aaecb98e784fd)

Triggered by @NickCao (15247171)
Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/48868555228/attempts/1

---
### `x86_64-linux`
:x: 4 packages failed to build:

- avalanche-cli
- python313Packages.slither-analyzer
- python313Packages.web3
- echidna
:white_check_mark: 16 packages built:

- blst
- btcli
- python313Packages.ckzg
- python313Packages.bittensor
- python313Packages.eth-tester
- python313Packages.py-evm
- python313Packages.eth-account
- python314Packages.ckzg
- python314Packages.eth-account
- python314Packages.eth-tester
- python314Packages.py-evm
- python314Packages.web3
- slither-analyzer
- python314Packages.slither-analyzer
- python314Packages.bittensor
- trezorctl

---
### `aarch64-linux`
:x: 2 packages failed to build:

- avalanche-cli
- echidna
:white_check_mark: 18 packages built:

- blst
- python313Packages.ckzg
- btcli
- python313Packages.bittensor
- python313Packages.py-evm
- python313Packages.slither-analyzer
- python313Packages.web3
- python313Packages.eth-account
- python314Packages.ckzg
- python314Packages.eth-account
- python314Packages.eth-tester
- python314Packages.py-evm
- python314Packages.slither-analyzer
- python314Packages.web3
- slither-analyzer
- python313Packages.eth-tester
- python314Packages.bittensor
- trezorctl
