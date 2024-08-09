From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] haskellPackages.doctest: Skip failing cabal-doctest tests
Date: Fri, 09 Aug 2024 06:46:19 +0000
Message-ID: <333379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333379
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is for merging into `haskell-updates` (PR #331380).

- Fixes eval of `tasty`, now that [tasty-1.5.1](https://hackage.haskell.org/package/tasty-1.5.1) is deprecated on Hackage.
- Fix eval of `monad-schedule`
- Disable some failing test cases in `doctest-0.22.6`. They want to execute commands such as `cabal path`. I'm not sure whether that is possible.
- Regenerate `hackage-packages.nix` and `transitive-broken.yaml`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/333379
base-commit: 87acb443bec1c7e88b7db4faf7c6f1b4a5fa4de3
