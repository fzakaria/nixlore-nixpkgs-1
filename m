From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "lib.filesystem.packagesFromDirectoryRecursive: refactor"
Date: Mon, 02 Dec 2024 07:22:21 +0000
Message-ID: <360996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360996
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#359941

Breaks installer tests, see https://hydra.nixos.org/build/280638285

---
GitHub: https://github.com/NixOS/nixpkgs/pull/360996
base-commit: f32579d1913e562fb02feeacb23e743c25842564
