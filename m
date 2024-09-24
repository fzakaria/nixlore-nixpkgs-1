From: "JasmineLowen" <JasmineLowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Extend rust `import-cargo-lock` tests to include `[workspace.lints]`
Date: Tue, 24 Sep 2024 08:14:09 +0000
Message-ID: <344158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344158
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

I did some sanity checking since I'm looking into some nix build issues in one of my projects. Since I did the checks in nixpkgs directly, I figured that I might as well upstream the extension to the existing tests.

## Things done

- [x] ran `nix-build -A pkgs.tests.importCargoLock.gitDependencyWorkspaceInheritance` ✅

---
GitHub: https://github.com/NixOS/nixpkgs/pull/344158
base-commit: b4cde4d7f1fc84f6ff41ad165dab793dedaedfa0
