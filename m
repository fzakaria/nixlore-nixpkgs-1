From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] k3s: use nixosTests.k3s as source reference for tests + minimal refactor
Date: Fri, 12 Jul 2024 14:55:47 +0000
Message-ID: <326575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326575
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- k3s: use nixosTests.k3s as source reference for tests

- k3s: minimal refactor
  - refactor passthru and expose k3s dependencies for update script
  - add missing phases hook
  - remove nested with
  - nixos/tests: move comments to test (clean-up)

I ask reviewers to avoid expanding the scope of this PR, because the refactor could go much longer and I don't have the time. Particularly update script, hash, etc.

CC @NixOS/k3s

---
GitHub: https://github.com/NixOS/nixpkgs/pull/326575
base-commit: 5f3fd5e599f3f915f82cf4652928e6fdd46112a7
