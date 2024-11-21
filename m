From: "nikolaizombie1" <fabio.matos999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] color-scheme-generator: init at v0.9.2
Date: Thu, 21 Nov 2024 00:39:09 +0000
Message-ID: <357727.patch.148d24c88a63@nixpkgs.nixlore.dev>
In-Reply-To: <357727@nixpkgs.nixlore.dev>
References: <357727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357727/commits/148d24c88a63876a63105cfd70ebf672a5b89f16
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nikolaizombie1/color_scheme_generator/releases/tag/v0.9.2
---
 .../co/color-scheme-generator/package.nix     | 21 ++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/co/color-scheme-generator/package.nix b/pkgs/by-name/co/color-scheme-generator/package.nix
index 74a66b49d0db..d94d5be9772a 100644
--- a/pkgs/by-name/co/color-scheme-generator/package.nix
+++ b/pkgs/by-name/co/color-scheme-generator/package.nix
@@ -1,4 +1,9 @@
-{ rustPlatform, fetchFromGitHub, lib, perl }:
+{
+  rustPlatform,
+  fetchFromGitHub,
+  lib,
+  perl,
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "color-scheme-generator";
@@ -27,11 +32,13 @@ rustPlatform.buildRustPackage rec {
     '';
     homespage = "https://github.com/nikolaizombie1/color_scheme_generator";
     license = licenses.gpl3;
-    maintainers = [{
-      name = "Fabio J. Matos Nieves";
-      email = "fabio.matos999@gmail.com";
-      githubId = "70602908";
-      github = "nikolaizombie1";
-    }];
+    maintainers = [
+      {
+        name = "Fabio J. Matos Nieves";
+        email = "fabio.matos999@gmail.com";
+        githubId = "70602908";
+        github = "nikolaizombie1";
+      }
+    ];
   };
 }
