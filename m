From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] cargo-tauri: 1.7.1-unstable-2024-08-16 -> 2.1.0
Date: Thu, 03 Oct 2024 23:51:34 +0000
Message-ID: <346277.patch.abbaa4be2cd0@nixpkgs.nixlore.dev>
In-Reply-To: <346277@nixpkgs.nixlore.dev>
References: <346277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346277/commits/abbaa4be2cd0eee3ff07653f9614c4203c618331
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tauri-apps/tauri/releases/tag/tauri-v2.1.0
Diff: https://github.com/tauri-apps/tauri/compare/2b61447dfc167ec11724f99671bf9e2de0bf6768...tauri-v2.1.0
---
 pkgs/by-name/ca/cargo-tauri/Cargo.lock        | 11659 ++++++++++++++++
 pkgs/by-name/ca/cargo-tauri/package.nix       |    42 +-
 pkgs/by-name/ca/cargo-tauri/test-app.nix      |    61 +-
 .../ca/cargo-tauri/update-time-crate.patch    |  1378 --
 4 files changed, 11716 insertions(+), 1424 deletions(-)
 create mode 100644 pkgs/by-name/ca/cargo-tauri/Cargo.lock
 delete mode 100644 pkgs/by-name/ca/cargo-tauri/update-time-crate.patch

[nixlore: this patch is 328189 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ca/cargo-tauri/Cargo.lock b/pkgs/by-name/ca/cargo-tauri/Cargo.lock
diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
diff --git a/pkgs/by-name/ca/cargo-tauri/test-app.nix b/pkgs/by-name/ca/cargo-tauri/test-app.nix
diff --git a/pkgs/by-name/ca/cargo-tauri/update-time-crate.patch b/pkgs/by-name/ca/cargo-tauri/update-time-crate.patch

The whole patch: https://github.com/NixOS/nixpkgs/commit/abbaa4be2cd0eee3ff07653f9614c4203c618331.patch
