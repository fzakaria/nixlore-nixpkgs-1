From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] cargo-tauri: 1.7.1-unstable-2024-08-16 -> 2.0.6
Date: Sun, 10 Nov 2024 20:44:17 +0000
Message-ID: <355062.patch.0539faa5397c@nixpkgs.nixlore.dev>
In-Reply-To: <355062@nixpkgs.nixlore.dev>
References: <355062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355062/commits/0539faa5397c26b93829ab66191e37bb1c565569
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tauri-apps/tauri/releases/tag/tauri-v2.0.6
Diff: https://github.com/tauri-apps/tauri/compare/2b61447dfc167ec11724f99671bf9e2de0bf6768...tauri-v2.0.6
---
 pkgs/by-name/ca/cargo-tauri/Cargo.lock        | 11371 ++++++++++++++++
 pkgs/by-name/ca/cargo-tauri/package.nix       |    41 +-
 pkgs/by-name/ca/cargo-tauri/test-app.nix      |    61 +-
 .../ca/cargo-tauri/update-time-crate.patch    |  1378 --
 4 files changed, 11427 insertions(+), 1424 deletions(-)
 create mode 100644 pkgs/by-name/ca/cargo-tauri/Cargo.lock
 delete mode 100644 pkgs/by-name/ca/cargo-tauri/update-time-crate.patch

[nixlore: this patch is 320389 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ca/cargo-tauri/Cargo.lock b/pkgs/by-name/ca/cargo-tauri/Cargo.lock
diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
diff --git a/pkgs/by-name/ca/cargo-tauri/test-app.nix b/pkgs/by-name/ca/cargo-tauri/test-app.nix
diff --git a/pkgs/by-name/ca/cargo-tauri/update-time-crate.patch b/pkgs/by-name/ca/cargo-tauri/update-time-crate.patch

The whole patch: https://github.com/NixOS/nixpkgs/commit/0539faa5397c26b93829ab66191e37bb1c565569.patch
