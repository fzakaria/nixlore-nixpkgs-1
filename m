From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libsForQt5.libqofono: 0.103 -> 0.123
Date: Fri, 19 Jul 2024 17:05:36 +0000
Message-ID: <328481.patch.083c370e9e92@nixpkgs.nixlore.dev>
In-Reply-To: <328481@nixpkgs.nixlore.dev>
References: <328481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328481/commits/083c370e9e92f725fcc74063ca87e1f63c1daeff
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git.sailfishos.org redirects to github.com/sailfishos
---
 pkgs/development/libraries/libqofono/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/libqofono/default.nix b/pkgs/development/libraries/libqofono/default.nix
index 0522df6b86c3..935733320a63 100644
--- a/pkgs/development/libraries/libqofono/default.nix
+++ b/pkgs/development/libraries/libqofono/default.nix
@@ -1,7 +1,7 @@
 { lib
 , substituteAll
 , mkDerivation
-, fetchFromGitLab
+, fetchFromGitHub
 , gitUpdater
 , mobile-broadband-provider-info
 , qmake
@@ -11,14 +11,13 @@
 
 mkDerivation rec {
   pname = "libqofono";
-  version = "0.103";
+  version = "0.123";
 
-  src = fetchFromGitLab {
-    domain = "git.sailfishos.org";
-    owner = "mer-core";
+  src = fetchFromGitHub {
+    owner = "sailfishos";
     repo = "libqofono";
     rev = version;
-    sha256 = "1ly5aj412ljcjvhqyry6nhiglbzzhczsy1a6w4i4fja60b2m1z45";
+    hash = "sha256-Ml86wHejSDyR2ibamuzg14GZ5S7zHBgPC9K5G+sgtC0=";
   };
 
   patches = [
