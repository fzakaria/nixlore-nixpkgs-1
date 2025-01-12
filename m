From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cargo-tauri: importCargoLock -> fetchCargoVendor
Date: Sun, 12 Jan 2025 20:23:10 +0000
Message-ID: <373276.patch.c3ec9dc49457@nixpkgs.nixlore.dev>
In-Reply-To: <373276@nixpkgs.nixlore.dev>
References: <373276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373276/commits/c3ec9dc494576d5d1dde153035116563dfcfe84f
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bd7ce4afbb250c7b269446bd07ad96dd2bf7311b)
---
 pkgs/by-name/ca/cargo-tauri/Cargo.lock  | 11659 ----------------------
 pkgs/by-name/ca/cargo-tauri/package.nix |     9 +-
 2 files changed, 2 insertions(+), 11666 deletions(-)
 delete mode 100644 pkgs/by-name/ca/cargo-tauri/Cargo.lock

[nixlore: this patch is 287441 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ca/cargo-tauri/Cargo.lock b/pkgs/by-name/ca/cargo-tauri/Cargo.lock
diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c3ec9dc494576d5d1dde153035116563dfcfe84f.patch
