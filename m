From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] edge-runtime: move to by-name
Date: Mon, 04 Nov 2024 07:45:07 +0000
Message-ID: <353595.patch.64c924e098fb@nixpkgs.nixlore.dev>
In-Reply-To: <353595@nixpkgs.nixlore.dev>
References: <353595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353595/commits/64c924e098fb8c2c2055f81317865fb8602c8c66
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edge-runtime/Cargo.lock       | 7119 +++++++++++++++++
 pkgs/by-name/ed/edge-runtime/librusty_v8.nix  |   22 +
 pkgs/by-name/ed/edge-runtime/package.nix      |   64 +
 pkgs/development/web/edge-runtime/Cargo.lock  | 7119 -----------------
 pkgs/development/web/edge-runtime/default.nix |   64 -
 .../web/edge-runtime/librusty_v8.nix          |   22 -
 pkgs/top-level/all-packages.nix               |    2 -
 7 files changed, 7205 insertions(+), 7207 deletions(-)
 create mode 100644 pkgs/by-name/ed/edge-runtime/Cargo.lock
 create mode 100644 pkgs/by-name/ed/edge-runtime/librusty_v8.nix
 create mode 100644 pkgs/by-name/ed/edge-runtime/package.nix
 delete mode 100644 pkgs/development/web/edge-runtime/Cargo.lock
 delete mode 100644 pkgs/development/web/edge-runtime/default.nix
 delete mode 100644 pkgs/development/web/edge-runtime/librusty_v8.nix

[nixlore: this patch is 358988 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ed/edge-runtime/Cargo.lock b/pkgs/by-name/ed/edge-runtime/Cargo.lock
diff --git a/pkgs/by-name/ed/edge-runtime/librusty_v8.nix b/pkgs/by-name/ed/edge-runtime/librusty_v8.nix
diff --git a/pkgs/by-name/ed/edge-runtime/package.nix b/pkgs/by-name/ed/edge-runtime/package.nix
diff --git a/pkgs/development/web/edge-runtime/Cargo.lock b/pkgs/development/web/edge-runtime/Cargo.lock
diff --git a/pkgs/development/web/edge-runtime/default.nix b/pkgs/development/web/edge-runtime/default.nix
diff --git a/pkgs/development/web/edge-runtime/librusty_v8.nix b/pkgs/development/web/edge-runtime/librusty_v8.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/64c924e098fb8c2c2055f81317865fb8602c8c66.patch
