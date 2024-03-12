From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] lib: use explicit name imports in `lib/systems`
Date: Tue, 12 Mar 2024 17:35:45 +0000
Message-ID: <295374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295374
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Using `with` at a top-level scope is [an anti-pattern](https://nix.dev/guides/best-practices#with-scopes). The tracking issue is https://github.com/NixOS/nixpkgs/issues/208242. This is a pure refactor: there is no functional change contained in this PR.

The tests found issues when I intentionally introduced them and obviously continue to pass.

Related: 
- https://github.com/NixOS/nixpkgs/pull/293901
- https://github.com/NixOS/nixpkgs/pull/294906

## Things done

- [x] Tested, as applicable:
  - [x] `nix-instantiate --strict --eval lib/tests/misc.nix`
  - [x] `lib/tests/modules.sh`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/295374
base-commit: 7872526e9c5332274ea5932a0c3270d6e4724f3b
