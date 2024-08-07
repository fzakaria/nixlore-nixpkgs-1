From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "python312Packages.textual: 0.72.0 -> 0.75.0"
Date: Wed, 07 Aug 2024 07:06:05 +0000
Message-ID: <332924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332924
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#332289

This PR is incomplete, and a hack to optional-dependencies should also be resolved upstream, like https://github.com/NixOS/nixpkgs/pull/332747.

cc @greg-hellings @drupol

---
GitHub: https://github.com/NixOS/nixpkgs/pull/332924
base-commit: 857ed9c81eb816a4a44119707618f6ca2466c81d
