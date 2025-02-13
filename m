From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openrgb,openrgb-plugin-effects,openrgb-plugin-hardwaresync: add liberodark to maintainers
Date: Thu, 13 Feb 2025 22:20:36 +0000
Message-ID: <381881.patch.bc24a4a47b71@nixpkgs.nixlore.dev>
In-Reply-To: <381881@nixpkgs.nixlore.dev>
References: <381881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381881/commits/bc24a4a47b71c78ecbe25a63cfb3fd0a7366404d
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrgb-plugin-effects/package.nix    | 11 +++++++----
 .../op/openrgb-plugin-hardwaresync/package.nix        | 11 +++++++----
 pkgs/by-name/op/openrgb/package.nix                   |  5 ++++-
 3 files changed, 18 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/op/openrgb-plugin-effects/package.nix b/pkgs/by-name/op/openrgb-plugin-effects/package.nix
index 70f96877ad79..972c87e13cfc 100644
--- a/pkgs/by-name/op/openrgb-plugin-effects/package.nix
+++ b/pkgs/by-name/op/openrgb-plugin-effects/package.nix
@@ -39,11 +39,14 @@ stdenv.mkDerivation (finalAttrs: {
     openal
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://gitlab.com/OpenRGBDevelopers/OpenRGBEffectsPlugin";
     description = "Effects plugin for OpenRGB";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ fgaz ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      fgaz
+      liberodark
+    ];
   };
 })
diff --git a/pkgs/by-name/op/openrgb-plugin-hardwaresync/package.nix b/pkgs/by-name/op/openrgb-plugin-hardwaresync/package.nix
index 970c0d38a059..21b1e691f8e9 100644
--- a/pkgs/by-name/op/openrgb-plugin-hardwaresync/package.nix
+++ b/pkgs/by-name/op/openrgb-plugin-hardwaresync/package.nix
@@ -42,11 +42,14 @@ stdenv.mkDerivation (finalAttrs: {
     wrapQtAppsHook
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://gitlab.com/OpenRGBDevelopers/OpenRGBHardwareSyncPlugin";
     description = "Sync your ARGB devices colors with hardware measures (CPU, GPU, fan speed, etc...)";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ fgaz ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      fgaz
+      liberodark
+    ];
   };
 })
diff --git a/pkgs/by-name/op/openrgb/package.nix b/pkgs/by-name/op/openrgb/package.nix
index 1974573c5a33..bd50541fefb5 100644
--- a/pkgs/by-name/op/openrgb/package.nix
+++ b/pkgs/by-name/op/openrgb/package.nix
@@ -86,7 +86,10 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Open source RGB lighting control";
     homepage = "https://gitlab.com/CalcProgrammer1/OpenRGB";
-    maintainers = with lib.maintainers; [ johnrtitor ];
+    maintainers = with lib.maintainers; [
+      johnrtitor
+      liberodark
+    ];
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     mainProgram = "openrgb";
