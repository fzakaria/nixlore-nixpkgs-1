From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tests.nixpkgs-check-by-name: More reliable .envrc reloading
Date: Sat, 18 Nov 2023 03:57:56 +0000
Message-ID: <268224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268224
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://github.com/nix-community/nix-direnv/issues/408 and https://github.com/nix-community/nix-direnv/pull/407

Discovered while reviewing https://github.com/NixOS/nixpkgs/pull/267048, which will benefit from this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/268224
base-commit: d9c118dd42f8b76323ea9ccdf38976eee157b55d
