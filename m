From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] [24.05] Haskell backports (cabal2nix, GHC expression refactor)
Date: Sat, 25 May 2024 21:14:30 +0000
Message-ID: <314679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314679
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Backport of #312934. We mainly want

- The GHC expression refactors (which only change patch order / whitespace), so we can backport future GHC changes.
- A new (minor) version of distribution-nixpkgs, so cabal2nix deals with `javascript-unknown-ghcjs` as it should. Sadly, this requires a Hackage bump and some unrelated changes to keep the package set working properly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/314679
base-commit: 0a9b617c42e81d5fd7b4ddac196c093a80ffefd3
