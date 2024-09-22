From: "linuxissuper" <m+nix@linuxistcool.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dolphin: refactor
Date: Sun, 22 Sep 2024 09:52:44 +0000
Message-ID: <343689.patch.9e22c5c6f5e4@nixpkgs.nixlore.dev>
In-Reply-To: <343689@nixpkgs.nixlore.dev>
References: <343689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343689/commits/9e22c5c6f5e4ee0eb0e5550d1716cb9553f85e75
X-GitHub-Login: linuxissuper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apply nixfmt
---
 pkgs/applications/kde/dolphin.nix | 80 +++++++++++++++++++++++++------
 1 file changed, 65 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/kde/dolphin.nix b/pkgs/applications/kde/dolphin.nix
index ad14f62d7c0f..69ce5b03e455 100644
--- a/pkgs/applications/kde/dolphin.nix
+++ b/pkgs/applications/kde/dolphin.nix
@@ -1,11 +1,34 @@
 {
-  mkDerivation, lib,
-  extra-cmake-modules, kdoctools,
-  baloo, baloo-widgets, kactivities, kbookmarks, kcmutils,
-  kcompletion, kconfig, kcoreaddons, kdbusaddons,
-  kfilemetadata, ki18n, kiconthemes, kinit, kio, knewstuff, knotifications,
-  kparts, ktexteditor, kwindowsystem, phonon, solid,
-  kuserfeedback, wayland, qtwayland, qtx11extras, qtimageformats
+  mkDerivation,
+  lib,
+  extra-cmake-modules,
+  kdoctools,
+  baloo,
+  baloo-widgets,
+  kactivities,
+  kbookmarks,
+  kcmutils,
+  kcompletion,
+  kconfig,
+  kcoreaddons,
+  kdbusaddons,
+  kfilemetadata,
+  ki18n,
+  kiconthemes,
+  kinit,
+  kio,
+  knewstuff,
+  knotifications,
+  kparts,
+  ktexteditor,
+  kwindowsystem,
+  phonon,
+  solid,
+  kuserfeedback,
+  wayland,
+  qtwayland,
+  qtx11extras,
+  qtimageformats,
 }:
 
 mkDerivation {
@@ -13,20 +36,47 @@ mkDerivation {
   meta = {
     homepage = "https://apps.kde.org/dolphin/";
     description = "KDE file manager";
-    license = with lib.licenses; [ gpl2Plus fdl12Plus ];
+    license = with lib.licenses; [
+      gpl2Plus
+      fdl12Plus
+    ];
     maintainers = [ lib.maintainers.ttuegel ];
   };
-  nativeBuildInputs = [ extra-cmake-modules kdoctools ];
+  nativeBuildInputs = [
+    extra-cmake-modules
+    kdoctools
+  ];
   propagatedUserEnvPkgs = [ baloo ];
   propagatedBuildInputs = [
-    baloo baloo-widgets kactivities kbookmarks kcmutils kcompletion kconfig
-    kcoreaddons kdbusaddons kfilemetadata ki18n kiconthemes
-    kinit kio knewstuff knotifications kparts ktexteditor kwindowsystem
-    phonon solid
+    baloo
+    baloo-widgets
+    kactivities
+    kbookmarks
+    kcmutils
+    kcompletion
+    kconfig
+    kcoreaddons
+    kdbusaddons
+    kfilemetadata
+    ki18n
+    kiconthemes
+    kinit
+    kio
+    knewstuff
+    knotifications
+    kparts
+    ktexteditor
+    kwindowsystem
+    phonon
+    solid
     kuserfeedback
-    wayland qtwayland
+    wayland
+    qtwayland
     qtx11extras
     qtimageformats
   ];
-  outputs = [ "out" "dev" ];
+  outputs = [
+    "out"
+    "dev"
+  ];
 }
