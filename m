From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rustdesk: move to by-name
Date: Sun, 21 Jul 2024 05:10:40 +0000
Message-ID: <328822.patch.8bed04d93fd5@nixpkgs.nixlore.dev>
In-Reply-To: <328822@nixpkgs.nixlore.dev>
References: <328822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328822/commits/8bed04d93fd5d24a3ce6689455c2fe49392e35cf
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/rustdesk/Cargo.lock     | 7470 -----------------
 .../networking/remote/rustdesk/default.nix    |  185 -
 pkgs/by-name/ru/rustdesk/Cargo.lock           | 7470 +++++++++++++++++
 pkgs/by-name/ru/rustdesk/package.nix          |  185 +
 pkgs/top-level/all-packages.nix               |    2 -
 5 files changed, 7655 insertions(+), 7657 deletions(-)
 delete mode 100644 pkgs/applications/networking/remote/rustdesk/Cargo.lock
 delete mode 100644 pkgs/applications/networking/remote/rustdesk/default.nix
 create mode 100644 pkgs/by-name/ru/rustdesk/Cargo.lock
 create mode 100644 pkgs/by-name/ru/rustdesk/package.nix

[nixlore: this patch is 389897 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/remote/rustdesk/Cargo.lock b/pkgs/applications/networking/remote/rustdesk/Cargo.lock
diff --git a/pkgs/applications/networking/remote/rustdesk/default.nix b/pkgs/applications/networking/remote/rustdesk/default.nix
diff --git a/pkgs/by-name/ru/rustdesk/Cargo.lock b/pkgs/by-name/ru/rustdesk/Cargo.lock
diff --git a/pkgs/by-name/ru/rustdesk/package.nix b/pkgs/by-name/ru/rustdesk/package.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/8bed04d93fd5d24a3ce6689455c2fe49392e35cf.patch
