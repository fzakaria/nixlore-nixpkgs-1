From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.libagent: 0.14.8 -> 0.15.0
Date: Sun, 08 Sep 2024 00:19:37 +0000
Message-ID: <340133.c2336491485@nixpkgs.nixlore.dev>
In-Reply-To: <340133@nixpkgs.nixlore.dev>
References: <340133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340133#issuecomment-2336491485
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 340133` at b7c311d3 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- ledger-agent (python312Packages.ledger-agent)
- python311Packages.ledger-agent

  7 packages built successfully:

- keepkey-agent (python312Packages.keepkey-agent)
- onlykey-agent
- python311Packages.keepkey-agent
- python311Packages.libagent
- python311Packages.trezor-agent
- python312Packages.libagent
- trezor-agent (python312Packages.trezor-agent)

--------

Result of `nixpkgs-review pr 340133` at b7c311d3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- keepkey-agent (python312Packages.keepkey-agent)
- ledger-agent (python312Packages.ledger-agent)
- onlykey-agent
- python311Packages.keepkey-agent
- python311Packages.ledger-agent
- python311Packages.libagent
- python311Packages.trezor-agent
- python312Packages.libagent
- trezor-agent (python312Packages.trezor-agent)
