From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] haskellPackages.quickspec: Unmark broken
Date: Sun, 18 Aug 2024 08:45:48 +0000
Message-ID: <335548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335548
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is for merging into `haskell-updates` (PR #331380).

- `quickspec` is no longer broken, so remove it from `broken.yaml`.
- `quickcheck-state-machine` has a SQLite example/test case. Version 0.8.0 has developed an incompatibility with `persistent-sqlite` (2.13.3.0). Easiest solution is to chop out the offending test module.
- `quickcheck-state-machine_0_10_0` is not broken.

The following packages now build on `x86_64-linux`:
- `haskellPackages.quickspec`
- `haskellPackages.quickcheck-state-machine`
- `haskellPackages.quickcheck-state-machine_0_10_0`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/335548
base-commit: 0499c817d295fb90ab282cee9c6044b7b9d7d9c4
