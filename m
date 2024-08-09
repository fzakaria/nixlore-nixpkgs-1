From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.feedback: Fix build
Date: Fri, 09 Aug 2024 07:29:40 +0000
Message-ID: <333386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333386
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is for merging into `haskell-updates` (PR #331380).

It fixes the build of the [feedback](https://github.com/NorfairKing/feedback) utility. cc @NorfairKing.

- [x] PR #333379 needs to be merged before this one.
- [x] `nix build .#haskellPackages.feedback` works on `x86_64-linux`.
- [x] `./result-bin/bin/feedback "nom build .#haskellPackages.feedback"` command works as expected.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/333386
base-commit: 8c78bd2878f63b2b2c73df17408fd216541f413d
