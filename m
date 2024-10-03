From: "Andre-Patrick Bubel" <code@apb.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] prusa-slicer, super-slicer, mediathekview: remove Moredread as maintainer
Date: Thu, 03 Oct 2024 01:21:43 +0000
Message-ID: <346040.patch.f2f3e9700c78@nixpkgs.nixlore.dev>
In-Reply-To: <346040@nixpkgs.nixlore.dev>
References: <346040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346040/commits/f2f3e9700c78c0c4d49c8e01dd623e0f3853443c
X-GitHub-Login: vandrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/prusa-slicer/default.nix      | 2 +-
 pkgs/applications/misc/prusa-slicer/super-slicer.nix | 2 +-
 pkgs/applications/video/mediathekview/default.nix    | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index ecce3066ed5b..8d68045e94dd 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -208,7 +208,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "G-code generator for 3D printer";
     homepage = "https://github.com/prusa3d/PrusaSlicer";
     license = licenses.agpl3Plus;
-    maintainers = with maintainers; [ moredread tweber tmarkus ];
+    maintainers = with maintainers; [ tweber tmarkus ];
     platforms = platforms.unix;
   } // lib.optionalAttrs (stdenv.hostPlatform.isDarwin) {
     mainProgram = "PrusaSlicer";
diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
index d790982b77ee..5e3bc69ebec7 100644
--- a/pkgs/applications/misc/prusa-slicer/super-slicer.nix
+++ b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
@@ -88,7 +88,7 @@ let
       inherit description;
       homepage = "https://github.com/supermerill/SuperSlicer";
       license = licenses.agpl3Plus;
-      maintainers = with maintainers; [ cab404 moredread tmarkus ];
+      maintainers = with maintainers; [ cab404 tmarkus ];
       mainProgram = "superslicer";
     };
 
diff --git a/pkgs/applications/video/mediathekview/default.nix b/pkgs/applications/video/mediathekview/default.nix
index 454b02923ee5..d83cd57b3199 100644
--- a/pkgs/applications/video/mediathekview/default.nix
+++ b/pkgs/applications/video/mediathekview/default.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.gpl3Plus;
     mainProgram = "mediathek";
-    maintainers = with maintainers; [ moredread ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.all;
   };
 }
