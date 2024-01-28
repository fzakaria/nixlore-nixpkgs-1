From: "mitchmindtree" <mail@mitchellnordine.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foundry: init at nightly-deb31169
Date: Sun, 28 Jan 2024 04:41:17 +0000
Message-ID: <284414.patch.9cfbe31a7412@nixpkgs.nixlore.dev>
In-Reply-To: <284414@nixpkgs.nixlore.dev>
References: <284414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284414/commits/9cfbe31a741213449eaa2d41e7bea41c991e7d77
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Foundry is a portable, modular toolkit for Ethereum application
development written in Rust.

An `update-svm-lists.sh` script is included as a helper for myself /
other maintainers to periodically update the solidity binary lists
required by the `svm-rs` crate.
---
 pkgs/by-name/fo/foundry/Cargo.lock            | 8633 +++++++++++++++++
 pkgs/by-name/fo/foundry/package.nix           |   72 +
 .../fo/foundry/svm-lists/linux-amd64.json     | 1047 ++
 .../fo/foundry/svm-lists/macosx-amd64.json    | 1190 +++
 pkgs/by-name/fo/foundry/update-svm-lists.sh   |   41 +
 5 files changed, 10983 insertions(+)
 create mode 100644 pkgs/by-name/fo/foundry/Cargo.lock
 create mode 100644 pkgs/by-name/fo/foundry/package.nix
 create mode 100644 pkgs/by-name/fo/foundry/svm-lists/linux-amd64.json
 create mode 100644 pkgs/by-name/fo/foundry/svm-lists/macosx-amd64.json
 create mode 100755 pkgs/by-name/fo/foundry/update-svm-lists.sh

[nixlore: this patch is 317906 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/fo/foundry/Cargo.lock b/pkgs/by-name/fo/foundry/Cargo.lock
diff --git a/pkgs/by-name/fo/foundry/package.nix b/pkgs/by-name/fo/foundry/package.nix
diff --git a/pkgs/by-name/fo/foundry/svm-lists/linux-amd64.json b/pkgs/by-name/fo/foundry/svm-lists/linux-amd64.json
diff --git a/pkgs/by-name/fo/foundry/svm-lists/macosx-amd64.json b/pkgs/by-name/fo/foundry/svm-lists/macosx-amd64.json
diff --git a/pkgs/by-name/fo/foundry/update-svm-lists.sh b/pkgs/by-name/fo/foundry/update-svm-lists.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/9cfbe31a741213449eaa2d41e7bea41c991e7d77.patch
