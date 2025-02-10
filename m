From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aflplusplus: add msanft as maintainer
Date: Mon, 10 Feb 2025 16:05:09 +0000
Message-ID: <380929.patch.aeae0a1f189c@nixpkgs.nixlore.dev>
In-Reply-To: <380929@nixpkgs.nixlore.dev>
References: <380929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380929/commits/aeae0a1f189cc4eea80aeb9f47dcf3a80cc278c4
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/aflplusplus/default.nix       | 1 +
 pkgs/tools/security/aflplusplus/libdislocator.nix | 5 ++++-
 pkgs/tools/security/aflplusplus/libtokencap.nix   | 5 ++++-
 pkgs/tools/security/aflplusplus/qemu.nix          | 5 ++++-
 4 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/aflplusplus/default.nix b/pkgs/tools/security/aflplusplus/default.nix
index 29eba5d87b63..2a0797668d35 100644
--- a/pkgs/tools/security/aflplusplus/default.nix
+++ b/pkgs/tools/security/aflplusplus/default.nix
@@ -209,6 +209,7 @@ let
       maintainers = with lib.maintainers; [
         ris
         mindavi
+        msanft
       ];
     };
   };
diff --git a/pkgs/tools/security/aflplusplus/libdislocator.nix b/pkgs/tools/security/aflplusplus/libdislocator.nix
index c99ba96a4339..cf1fec671440 100644
--- a/pkgs/tools/security/aflplusplus/libdislocator.nix
+++ b/pkgs/tools/security/aflplusplus/libdislocator.nix
@@ -35,6 +35,9 @@ stdenv.mkDerivation {
       several ways
     '';
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ ris ];
+    maintainers = with lib.maintainers; [
+      ris
+      msanft
+    ];
   };
 }
diff --git a/pkgs/tools/security/aflplusplus/libtokencap.nix b/pkgs/tools/security/aflplusplus/libtokencap.nix
index 428dff5bdb9c..083cf8eaaac8 100644
--- a/pkgs/tools/security/aflplusplus/libtokencap.nix
+++ b/pkgs/tools/security/aflplusplus/libtokencap.nix
@@ -31,6 +31,9 @@ stdenv.mkDerivation {
     homepage = "https://github.com/AFLplusplus/AFLplusplus";
     description = "strcmp & memcmp token capture library";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ ris ];
+    maintainers = with lib.maintainers; [
+      ris
+      msanft
+    ];
   };
 }
diff --git a/pkgs/tools/security/aflplusplus/qemu.nix b/pkgs/tools/security/aflplusplus/qemu.nix
index 5cdf3c04f890..515738fa163d 100644
--- a/pkgs/tools/security/aflplusplus/qemu.nix
+++ b/pkgs/tools/security/aflplusplus/qemu.nix
@@ -140,7 +140,10 @@ stdenv.mkDerivation {
     homepage = "https://github.com/AFLplusplus/qemuafl";
     description = "Fork of QEMU with AFL++ instrumentation support";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ ris ];
+    maintainers = with lib.maintainers; [
+      ris
+      msanft
+    ];
     platforms = lib.platforms.linux;
   };
 }
