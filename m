From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] cargo-tauri: use new cargo fetcher
Date: Tue, 19 Nov 2024 13:21:18 +0000
Message-ID: <357268.patch.5640c19dc7f4@nixpkgs.nixlore.dev>
In-Reply-To: <357268@nixpkgs.nixlore.dev>
References: <357268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357268/commits/5640c19dc7f46fe6f92950ca9de064a62ea915fe
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-tauri/Cargo.lock  | 11659 ----------------------
 pkgs/by-name/ca/cargo-tauri/package.nix |     8 +-
 2 files changed, 2 insertions(+), 11665 deletions(-)
 delete mode 100644 pkgs/by-name/ca/cargo-tauri/Cargo.lock

[nixlore: this patch is 287244 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ca/cargo-tauri/Cargo.lock b/pkgs/by-name/ca/cargo-tauri/Cargo.lock
diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/5640c19dc7f46fe6f92950ca9de064a62ea915fe.patch
