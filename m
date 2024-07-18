From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] turbo: migrate to by-name
Date: Thu, 18 Jul 2024 23:56:40 +0000
Message-ID: <328295.patch.ccb7d30b590e@nixpkgs.nixlore.dev>
In-Reply-To: <328295@nixpkgs.nixlore.dev>
References: <328295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328295/commits/ccb7d30b590e042d8d5357eed0e7745096919ac1
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turbo-unwrapped/Cargo.lock  | 13638 ++++++++++++++++++
 pkgs/by-name/tu/turbo-unwrapped/package.nix |    71 +
 pkgs/by-name/tu/turbo/package.nix           |    16 +
 pkgs/tools/misc/turbo/Cargo.lock            | 13638 ------------------
 pkgs/tools/misc/turbo/default.nix           |    71 -
 pkgs/tools/misc/turbo/wrapper.nix           |    16 -
 pkgs/top-level/all-packages.nix             |     4 -
 7 files changed, 13725 insertions(+), 13729 deletions(-)
 create mode 100644 pkgs/by-name/tu/turbo-unwrapped/Cargo.lock
 create mode 100644 pkgs/by-name/tu/turbo-unwrapped/package.nix
 create mode 100644 pkgs/by-name/tu/turbo/package.nix
 delete mode 100644 pkgs/tools/misc/turbo/Cargo.lock
 delete mode 100644 pkgs/tools/misc/turbo/default.nix
 delete mode 100644 pkgs/tools/misc/turbo/wrapper.nix

[nixlore: this patch is 669522 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/tu/turbo-unwrapped/Cargo.lock b/pkgs/by-name/tu/turbo-unwrapped/Cargo.lock
diff --git a/pkgs/by-name/tu/turbo-unwrapped/package.nix b/pkgs/by-name/tu/turbo-unwrapped/package.nix
diff --git a/pkgs/by-name/tu/turbo/package.nix b/pkgs/by-name/tu/turbo/package.nix
diff --git a/pkgs/tools/misc/turbo/Cargo.lock b/pkgs/tools/misc/turbo/Cargo.lock
diff --git a/pkgs/tools/misc/turbo/default.nix b/pkgs/tools/misc/turbo/default.nix
diff --git a/pkgs/tools/misc/turbo/wrapper.nix b/pkgs/tools/misc/turbo/wrapper.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/ccb7d30b590e042d8d5357eed0e7745096919ac1.patch
