From: "Igal Tabachnik" <hmemcpy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add keegancsmith, owickstrom
Date: Wed, 14 May 2025 06:26:42 +0000
Message-ID: <406949.patch.2cd024877bf3@nixpkgs.nixlore.dev>
In-Reply-To: <406949@nixpkgs.nixlore.dev>
References: <406949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406949/commits/2cd024877bf3f1dd3a83c8d29b43be7ee58d34ee
X-GitHub-Login: hmemcpy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 12 ++++++++++++
 pkgs/by-name/am/amp-cli/package.nix |  5 +++--
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8caf926ee848..f385aed48b0c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12687,6 +12687,12 @@
     githubId = 37185887;
     name = "Calvin Kim";
   };
+  keegancsmith = {
+    email = "keegan.csmith@gmail.com";
+    name = "Keegan Carruthers-Smith";
+    github = "keegancsmith";
+    githubId = 187831;
+  };
   keenanweaver = {
     email = "keenanweaver@protonmail.com";
     name = "Keenan Weaver";
@@ -18510,6 +18516,12 @@
     github = "ovlach";
     githubId = 4405107;
   };
+  owickstrom = {
+    email = "oskar@wickstrom.tech";
+    name = "Oskar Wickström";
+    github = "owickstrom";
+    githubId = 1464328;
+  };
   oxalica = {
     email = "oxalicc@pm.me";
     github = "oxalica";
diff --git a/pkgs/by-name/am/amp-cli/package.nix b/pkgs/by-name/am/amp-cli/package.nix
index e4a40ba73550..a8bb089dc506 100644
--- a/pkgs/by-name/am/amp-cli/package.nix
+++ b/pkgs/by-name/am/amp-cli/package.nix
@@ -75,8 +75,9 @@ buildNpmPackage rec {
     homepage = "https://github.com/sourcegraph/amp";
     downloadPage = "https://www.npmjs.com/package/@sourcegraph/amp";
     license = lib.licenses.unfree;
-    maintainers = [
-      # Add maintainer(s) here, e.g., lib.maintainers.your_github_username
+    maintainers = with lib.maintainers; [
+      keegancsmith
+      owickstrom
     ];
     mainProgram = "amp";
   };
