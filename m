From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-editor: use fetchCargoVendor
Date: Wed, 20 Nov 2024 23:08:30 +0000
Message-ID: <357701.patch.de79f65cfe7c@nixpkgs.nixlore.dev>
In-Reply-To: <357701@nixpkgs.nixlore.dev>
References: <357701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357701/commits/de79f65cfe7cb8a3c5bc71e46b5bb833ad3bf02f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zed-editor/Cargo.lock  | 15831 -----------------------
 pkgs/by-name/ze/zed-editor/package.nix |    24 +-
 2 files changed, 2 insertions(+), 15853 deletions(-)
 delete mode 100644 pkgs/by-name/ze/zed-editor/Cargo.lock

[nixlore: this patch is 363687 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ze/zed-editor/Cargo.lock b/pkgs/by-name/ze/zed-editor/Cargo.lock
diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/de79f65cfe7cb8a3c5bc71e46b5bb833ad3bf02f.patch
