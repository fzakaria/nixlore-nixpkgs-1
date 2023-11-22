From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nix-serve: fix module compatibility with unflaked Nix
Date: Wed, 22 Nov 2023 20:55:03 +0000
Message-ID: <269280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269280
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option `extra-allowed-users` was introduced in Nix 2.4, and fails config validation on Nix 2.3.

Relates to https://github.com/NixOS/nix/issues/9412

Breakage discovered in https://cl.tvl.fyi/c/depot/+/10083, commit that introduced the bug was 44cf4801c0937b76cc6f416a0b160b5d1b3286af

---
GitHub: https://github.com/NixOS/nixpkgs/pull/269280
base-commit: 754f40a5ffe658704381e6cb01d7f8fb030e8ac9
