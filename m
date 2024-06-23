From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "rust: Write config.toml not config"
Date: Sun, 23 Jun 2024 16:33:14 +0000
Message-ID: <321998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321998
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#321095, as it breaks Cargo FOD hashes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/321998
base-commit: a7694217f3bfe86f51ce03fea042b1e66b2b1efd
