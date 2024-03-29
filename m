From: "linsui" <linsui@inbox.lv>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pot: 2.7.4 -> 2.7.9
Date: Fri, 29 Mar 2024 09:19:56 +0000
Message-ID: <299936.patch.22af4116cf06@nixpkgs.nixlore.dev>
In-Reply-To: <299936@nixpkgs.nixlore.dev>
References: <299936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299936/commits/22af4116cf06b058c19548e0771458b16050ea9d
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pot/Cargo.lock  | 7348 -----------------------
 pkgs/applications/misc/pot/default.nix |  138 -
 pkgs/by-name/po/pot/Cargo.lock         | 7358 ++++++++++++++++++++++++
 pkgs/by-name/po/pot/package.nix        |  138 +
 pkgs/top-level/all-packages.nix        |    2 -
 5 files changed, 7496 insertions(+), 7488 deletions(-)
 delete mode 100644 pkgs/applications/misc/pot/Cargo.lock
 delete mode 100644 pkgs/applications/misc/pot/default.nix
 create mode 100644 pkgs/by-name/po/pot/Cargo.lock
 create mode 100644 pkgs/by-name/po/pot/package.nix

[nixlore: this patch is 379339 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/misc/pot/Cargo.lock b/pkgs/applications/misc/pot/Cargo.lock
diff --git a/pkgs/applications/misc/pot/default.nix b/pkgs/applications/misc/pot/default.nix
diff --git a/pkgs/by-name/po/pot/Cargo.lock b/pkgs/by-name/po/pot/Cargo.lock
diff --git a/pkgs/by-name/po/pot/package.nix b/pkgs/by-name/po/pot/package.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/22af4116cf06b058c19548e0771458b16050ea9d.patch
