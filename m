From: "Andre-Patrick Bubel" <code@apb.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prusa-slicer, super-slicer, mediathekview: remove Moredread as maintainer
Date: Sat, 09 Nov 2024 15:20:41 +0000
Message-ID: <354794.patch.b89f8a710d16@nixpkgs.nixlore.dev>
In-Reply-To: <354794@nixpkgs.nixlore.dev>
References: <354794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354794/commits/b89f8a710d16c50e68ec697fd508b271c7809ccf
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/prusa-slicer/default.nix      | 2 +-
 pkgs/applications/misc/prusa-slicer/super-slicer.nix | 2 +-
 pkgs/by-name/me/mediathekview/package.nix            | 2 +-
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
 
diff --git a/pkgs/by-name/me/mediathekview/package.nix b/pkgs/by-name/me/mediathekview/package.nix
index 454b02923ee5..d83cd57b3199 100644
--- a/pkgs/by-name/me/mediathekview/package.nix
+++ b/pkgs/by-name/me/mediathekview/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.gpl3Plus;
     mainProgram = "mediathek";
-    maintainers = with maintainers; [ moredread ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.all;
   };
 }
