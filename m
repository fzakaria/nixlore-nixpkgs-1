From: "arunoruto" <mirza.arnaut@tu-dortmund.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] candy-icons: unstable-2023-12-31 -> 0-unstable-2024-10-22
Date: Sun, 27 Oct 2024 11:00:13 +0000
Message-ID: <351624.patch.3611af436e4f@nixpkgs.nixlore.dev>
In-Reply-To: <351624@nixpkgs.nixlore.dev>
References: <351624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351624/commits/3611af436e4fe7327685f633ec1af9a9534dbf4b
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/candy-icons/package.nix | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ca/candy-icons/package.nix b/pkgs/by-name/ca/candy-icons/package.nix
index fb926197fa99..ab9bbd8a9244 100644
--- a/pkgs/by-name/ca/candy-icons/package.nix
+++ b/pkgs/by-name/ca/candy-icons/package.nix
@@ -1,23 +1,22 @@
-{ lib
-, stdenvNoCC
-, fetchFromGitHub
-, gtk3
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  gtk3,
 }:
 
 stdenvNoCC.mkDerivation {
   pname = "candy-icons";
-  version = "unstable-2023-12-31";
+  version = "0-unstable-2024-10-22";
 
   src = fetchFromGitHub {
     owner = "EliverLara";
     repo = "candy-icons";
-    rev = "e4464d7b4d8e1821025447b2064b6a8f5c4c8c89";
-    hash = "sha256-XdYjxWf8R4b1GK2iFQnoEOWykc19ZT37ki83WeESQBM=";
+    rev = "f8a4125d338d86a58723ab36f9f827248d07c85c";
+    hash = "sha256-Bv91a5NglKWwddqx0kPgdCrik9SOPtcfQFJDWOdcQG4=";
   };
 
-  nativeBuildInputs = [
-    gtk3
-  ];
+  nativeBuildInputs = [ gtk3 ];
 
   dontDropIconThemeCache = true;
 
@@ -36,6 +35,9 @@ stdenvNoCC.mkDerivation {
     description = "Icon theme colored with sweet gradients";
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ clr-cera ];
+    maintainers = with maintainers; [
+      clr-cera
+      arunoruto
+    ];
   };
 }
