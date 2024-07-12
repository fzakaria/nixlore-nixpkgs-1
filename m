From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgrade ansible and ansible-core
Date: Fri, 12 Jul 2024 00:11:56 +0000
Message-ID: <324076.c2224150817@nixpkgs.nixlore.dev>
In-Reply-To: <324076@nixpkgs.nixlore.dev>
References: <324076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324076#issuecomment-2224150817
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 324076` at e315597f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- ansible-later <https://gist.github.com/natsukium/cc71925aa3494ff3805ade6a69d03bde>
- ansible-navigator (python312Packages.ansible-navigator)
- python311Packages.ansible-kernel
- python311Packages.ansible-runner <https://gist.github.com/natsukium/c31b08d72dcac09fd87f2597749ad6a1>
- python311Packages.pytest-ansible <https://gist.github.com/natsukium/0823912fcfb64b64a6f71d71c26940ac>
- python312Packages.ansible-kernel
- python312Packages.ansible-runner <https://gist.github.com/natsukium/d775034b041937dba9195ce4940b892d>
- python312Packages.pytest-ansible <https://gist.github.com/natsukium/d4110b2069b6cc6862ae8ada52375245>

  12 packages built successfully:

- ansible (ansible_2_17 ,python312Packages.ansible-core)
- ansible-lint
- ansible_2_16
- molecule (python312Packages.molecule)
- python311Packages.ansible-compat
- python311Packages.ansible-core
- python311Packages.ansible-vault-rw
- python311Packages.molecule
- python311Packages.pytest-testinfra
- python312Packages.ansible-compat
- python312Packages.ansible-vault-rw
- python312Packages.pytest-testinfra

--------

Result of `nixpkgs-review pr 324076` at 323a0d08 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- ansible-later <https://gist.github.com/natsukium/3fa672fac6e33a15e097c6d99148a5d5>
- ansible-navigator
- kargo
- python311Packages.ansible-kernel
- python311Packages.ansible-runner <https://gist.github.com/natsukium/f61fdbc93c1d9a6b7418494084cd8191>
- python312Packages.ansible-kernel
- python312Packages.ansible-runner <https://gist.github.com/natsukium/890cbbd09fe730aebc13638ed30cb9f7>

  14 packages built successfully:

- ansible (ansible_2_17 ,python312Packages.ansible-core)
- ansible-lint
- ansible_2_16
- molecule (python312Packages.molecule)
- python311Packages.ansible-compat
- python311Packages.ansible-core
- python311Packages.ansible-vault-rw
- python311Packages.molecule
- python311Packages.pytest-ansible
- python311Packages.pytest-testinfra
- python312Packages.ansible-compat
- python312Packages.ansible-vault-rw
- python312Packages.pytest-ansible
- python312Packages.pytest-testinfra
