From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] gruvbox-plus-icons: format with nixfmt
Date: Sat, 11 Jan 2025 13:06:42 +0000
Message-ID: <372925.patch.7d3ee760afa7@nixpkgs.nixlore.dev>
In-Reply-To: <372925@nixpkgs.nixlore.dev>
References: <372925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372925/commits/7d3ee760afa7621eb6d72783dcf8af926d636fc9
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/gr/gruvbox-plus-icons/package.nix | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gr/gruvbox-plus-icons/package.nix b/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
index 9849f563b736..6b054c7f4be9 100644
--- a/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
+++ b/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
@@ -1,11 +1,11 @@
 {
-  lib
-, stdenvNoCC
-, fetchFromGitHub
-, gtk3
-, plasma5Packages
-, gnome-icon-theme
-, hicolor-icon-theme
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  gtk3,
+  plasma5Packages,
+  gnome-icon-theme,
+  hicolor-icon-theme,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -21,7 +21,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ gtk3 ];
 
-  propagatedBuildInputs = [ plasma5Packages.breeze-icons gnome-icon-theme hicolor-icon-theme ];
+  propagatedBuildInputs = [
+    plasma5Packages.breeze-icons
+    gnome-icon-theme
+    hicolor-icon-theme
+  ];
 
   installPhase = ''
     runHook preInstall
@@ -42,6 +46,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/SylEleuth/gruvbox-plus-icon-pack";
     license = licenses.gpl3Only;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ eureka-cpu ];
+    maintainers = with maintainers; [
+      eureka-cpu
+    ];
   };
 })
