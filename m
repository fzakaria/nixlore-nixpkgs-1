From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell tests suites cannot be run with ghc 9.10
Date: Sun, 12 May 2024 10:20:02 +0000
Message-ID: <311024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311024
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Building with ghc 9.10 shows me:

```
       > Running phase: checkPhase
       > Error: [Cabal-8123]
       > Use of GHC's environment variable GHC_PACKAGE_PATH is incompatible with Cabal. Use the flag --package-db to specify a package database (it can be used multiple times).
```

We need this for the checkPhase as well:
https://github.com/NixOS/nixpkgs/blob/45946fbf0fa452d874f92095552a1a7888fd6d73/pkgs/development/haskell-modules/generic-builder.nix#L531

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311024
