From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nym: move to by-name; nixfmt
Date: Thu, 03 Oct 2024 09:57:57 +0000
Message-ID: <346128.patch.e63e39988ac9@nixpkgs.nixlore.dev>
In-Reply-To: <346128@nixpkgs.nixlore.dev>
References: <346128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346128/commits/e63e39988ac9b30adab7b5ed37642ab0fecf9e4d
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/nym/Cargo.lock  | 7899 ------------------
 pkgs/applications/networking/nym/default.nix |   84 -
 pkgs/by-name/ny/nym/Cargo.lock               | 7899 ++++++++++++++++++
 pkgs/by-name/ny/nym/package.nix              |   89 +
 pkgs/top-level/all-packages.nix              |    4 -
 5 files changed, 7988 insertions(+), 7987 deletions(-)
 delete mode 100644 pkgs/applications/networking/nym/Cargo.lock
 delete mode 100644 pkgs/applications/networking/nym/default.nix
 create mode 100644 pkgs/by-name/ny/nym/Cargo.lock
 create mode 100644 pkgs/by-name/ny/nym/package.nix

[nixlore: this patch is 381508 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/nym/Cargo.lock b/pkgs/applications/networking/nym/Cargo.lock
diff --git a/pkgs/applications/networking/nym/default.nix b/pkgs/applications/networking/nym/default.nix
diff --git a/pkgs/by-name/ny/nym/Cargo.lock b/pkgs/by-name/ny/nym/Cargo.lock
diff --git a/pkgs/by-name/ny/nym/package.nix b/pkgs/by-name/ny/nym/package.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/e63e39988ac9b30adab7b5ed37642ab0fecf9e4d.patch
