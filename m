From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ansible_2_16: init at 2.16.2; ansible_2_13: remove
Date: Sat, 30 Dec 2023 12:59:08 +0000
Message-ID: <277719.c1872523507@nixpkgs.nixlore.dev>
In-Reply-To: <277719@nixpkgs.nixlore.dev>
References: <277719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277719#issuecomment-1872523507
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 277719` at 32cf1b2f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.pytest-ansible <https://gist.github.com/natsukium/291d3ce539472b81e26ba8f66f421ae3>
- python311Packages.pytest-ansible <https://gist.github.com/natsukium/07883dc01df843f891ed3f16af01a826>

  18 packages built successfully:

- ansible (python311Packages.ansible-core)
- ansible-later
- ansible-lint
- ansible_2_15
- kargo
- molecule (python311Packages.molecule)
- python310Packages.ansible-compat
- python310Packages.ansible-core
- python310Packages.ansible-kernel
- python310Packages.ansible-runner
- python310Packages.ansible-vault-rw
- python310Packages.molecule
- python310Packages.pytest-testinfra
- python311Packages.ansible-compat
- python311Packages.ansible-kernel
- python311Packages.ansible-runner
- python311Packages.ansible-vault-rw
- python311Packages.pytest-testinfra
