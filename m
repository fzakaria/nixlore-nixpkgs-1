From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/doc: recommend usage of `--use-remote-sudo` when switching configurations"
Date: Tue, 18 Mar 2025 11:35:05 +0000
Message-ID: <390935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390935
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#342338, due to an unresolved discussion regarding `--use-remote-sudo`'s need, and the fact `nixos-rebuild-ng` has deprecated the flag.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/390935
base-commit: 37aabe886f68ec07c75c0d5b55c15091fa1e60f7
