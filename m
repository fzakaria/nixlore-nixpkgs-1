From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] foomatic-db*: add leading digit to version attribute
Date: Fri, 06 Dec 2024 14:56:06 +0000
Message-ID: <362443.patch.3195f0788845@nixpkgs.nixlore.dev>
In-Reply-To: <362443@nixpkgs.nixlore.dev>
References: <362443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362443/commits/3195f0788845570503374f2e31e56c406bab190b
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...as mandated by current /pkgs/README.md#versioning .
---
 pkgs/by-name/fo/foomatic-db-engine/package.nix  | 2 +-
 pkgs/by-name/fo/foomatic-db-nonfree/package.nix | 2 +-
 pkgs/by-name/fo/foomatic-db/package.nix         | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/foomatic-db-engine/package.nix b/pkgs/by-name/fo/foomatic-db-engine/package.nix
index 5408f7eff38e..d9ae78139192 100644
--- a/pkgs/by-name/fo/foomatic-db-engine/package.nix
+++ b/pkgs/by-name/fo/foomatic-db-engine/package.nix
@@ -17,7 +17,7 @@
 
 perlPackages.buildPerlPackage rec {
   pname = "foomatic-db-engine";
-  version = "unstable-2024-02-10";
+  version = "0-unstable-2024-02-10";
 
   src = fetchFromGitHub {
     # there is also a daily snapshot at the `downloadPage`,
diff --git a/pkgs/by-name/fo/foomatic-db-nonfree/package.nix b/pkgs/by-name/fo/foomatic-db-nonfree/package.nix
index a433b58a0ac9..c67362a49dee 100644
--- a/pkgs/by-name/fo/foomatic-db-nonfree/package.nix
+++ b/pkgs/by-name/fo/foomatic-db-nonfree/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "foomatic-db-nonfree";
-  version = "unstable-2015-06-05";
+  version = "0-unstable-2015-06-05";
 
   src = fetchFromGitHub {
     # there is also a daily snapshot at the `downloadPage`,
diff --git a/pkgs/by-name/fo/foomatic-db/package.nix b/pkgs/by-name/fo/foomatic-db/package.nix
index 4f2a08952a4a..4ac77e20f8d6 100644
--- a/pkgs/by-name/fo/foomatic-db/package.nix
+++ b/pkgs/by-name/fo/foomatic-db/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "foomatic-db";
-  version = "unstable-2024-08-13";
+  version = "0-unstable-2024-08-13";
 
   src = fetchFromGitHub {
     # there is also a daily snapshot at the `downloadPage`,
