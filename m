From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] haskellPackages.haskell-gi: Drop obsolete patches
Date: Thu, 04 Jul 2024 11:48:17 +0000
Message-ID: <324543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324543
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is for merging into `haskell-updates` (PR #321948)

It should fix the build of `taffybar`.

1. `haskell-gi` doesn't need a patch any more.
2. While we are here, `gi-vte` also doesn't need a patch any more (_I think_ - builds pending).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/324543
base-commit: 3a750ddb7c367cdc5df0420d79c19b751e1360c4
