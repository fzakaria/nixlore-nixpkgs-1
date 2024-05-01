From: "Eric Yen" <eric@ericyen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] more work in progress
Date: Wed, 01 May 2024 02:56:59 +0000
Message-ID: <308151.patch.db6d64849fd0@nixpkgs.nixlore.dev>
In-Reply-To: <308151@nixpkgs.nixlore.dev>
References: <308151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308151/commits/db6d64849fd0a2eda4e7ccb5030cce1a2350d3ff
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/collabora.nix |   123 +
 .../applications/office/collabora/default.nix |   104 +
 .../patches/0002.package-lock-update.diff     | 10147 ++++++++++++++++
 .../office/libreoffice/default.nix            |     8 +-
 pkgs/top-level/all-packages.nix               |     2 +-
 5 files changed, 10382 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/services/web-apps/collabora.nix
 create mode 100644 pkgs/applications/office/collabora/default.nix
 create mode 100644 pkgs/applications/office/collabora/patches/0002.package-lock-update.diff

[nixlore: this patch is 435467 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/services/web-apps/collabora.nix b/nixos/modules/services/web-apps/collabora.nix
diff --git a/pkgs/applications/office/collabora/default.nix b/pkgs/applications/office/collabora/default.nix
diff --git a/pkgs/applications/office/collabora/patches/0002.package-lock-update.diff b/pkgs/applications/office/collabora/patches/0002.package-lock-update.diff
diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/db6d64849fd0a2eda4e7ccb5030cce1a2350d3ff.patch
