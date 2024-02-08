From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] haskellPackages.package-version: Not broken
Date: Thu, 08 Feb 2024 03:30:56 +0000
Message-ID: <287119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287119
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is for merging into the `haskell-updates` branch (PR #279413). cc @sternenseemann.

Tested with:
```
nix build .#haskell.packages.ghc9{4,6,8}.package-version
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/287119
base-commit: 1e13dfffc62853d8f038b97ffe6383b0aad02836
