From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] base16-builder: Migrate to buildNpmPackage
Date: Fri, 08 Nov 2024 10:31:18 +0000
Message-ID: <354449.patch.bdec66682b82@nixpkgs.nixlore.dev>
In-Reply-To: <354449@nixpkgs.nixlore.dev>
References: <354449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354449/commits/bdec66682b82aff1b654cb436067942872e5e8ed
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/base16-builder/default.nix          |    33 +-
 pkgs/misc/base16-builder/generate.sh          |     7 -
 .../node-packages-generated.nix               |  1875 ---
 pkgs/misc/base16-builder/node-packages.json   |     3 -
 pkgs/misc/base16-builder/node-packages.nix    |    17 -
 pkgs/misc/base16-builder/package-lock.json    | 11605 ++++++++++++++++
 6 files changed, 11632 insertions(+), 1908 deletions(-)
 delete mode 100755 pkgs/misc/base16-builder/generate.sh
 delete mode 100644 pkgs/misc/base16-builder/node-packages-generated.nix
 delete mode 100644 pkgs/misc/base16-builder/node-packages.json
 delete mode 100644 pkgs/misc/base16-builder/node-packages.nix
 create mode 100644 pkgs/misc/base16-builder/package-lock.json

[nixlore: this patch is 520881 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/misc/base16-builder/default.nix b/pkgs/misc/base16-builder/default.nix
diff --git a/pkgs/misc/base16-builder/generate.sh b/pkgs/misc/base16-builder/generate.sh
diff --git a/pkgs/misc/base16-builder/node-packages-generated.nix b/pkgs/misc/base16-builder/node-packages-generated.nix
diff --git a/pkgs/misc/base16-builder/node-packages.json b/pkgs/misc/base16-builder/node-packages.json
diff --git a/pkgs/misc/base16-builder/node-packages.nix b/pkgs/misc/base16-builder/node-packages.nix
diff --git a/pkgs/misc/base16-builder/package-lock.json b/pkgs/misc/base16-builder/package-lock.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/bdec66682b82aff1b654cb436067942872e5e8ed.patch
