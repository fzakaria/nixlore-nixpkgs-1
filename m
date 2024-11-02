From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdm: 2.19.3 -> 2.22.1
Date: Sat, 02 Nov 2024 06:42:48 +0000
Message-ID: <353056.c2452896396@nixpkgs.nixlore.dev>
In-Reply-To: <353056@nixpkgs.nixlore.dev>
References: <353056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353056#issuecomment-2452896396
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 353056` at 24245101 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  :fast_forward: 1 package marked as broken and skipped:

- ansible-later

  :x: 8 packages failed to build:

- ansible-lint
- ansible-navigator
- molecule (python312Packages.molecule)
- python311Packages.ansible-compat <https://gist.github.com/natsukium/bdf62c9e4fecfd784811e5c9dec30f79>
- python311Packages.molecule
- python311Packages.pytest-ansible
- python312Packages.ansible-compat <https://gist.github.com/natsukium/937dafc3e390591039b3165e9785f27e>
- python312Packages.pytest-ansible

  :white_check_mark: 16 packages built:

- ansible (python312Packages.ansible-core)
- ansible_2_15
- ansible_2_16
- mcdreforged
- pdm
- python311Packages.ansible-core
- python311Packages.ansible-kernel
- python311Packages.ansible-runner
- python311Packages.ansible-vault-rw
- python311Packages.pytest-testinfra
- python311Packages.resolvelib
- python312Packages.ansible-kernel
- python312Packages.ansible-runner
- python312Packages.ansible-vault-rw
- python312Packages.pytest-testinfra
- python312Packages.resolvelib
