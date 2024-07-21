From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] b3sum: reformat
Date: Sun, 21 Jul 2024 19:03:41 +0000
Message-ID: <328965.patch.0e6623970ee4@nixpkgs.nixlore.dev>
In-Reply-To: <328965@nixpkgs.nixlore.dev>
References: <328965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328965/commits/0e6623970ee414ac9674d65e701c3028db0837cc
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/b3sum/default.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/b3sum/default.nix b/pkgs/tools/security/b3sum/default.nix
index 2f47288b4f7b..1a2580bd1d9f 100644
--- a/pkgs/tools/security/b3sum/default.nix
+++ b/pkgs/tools/security/b3sum/default.nix
@@ -1,4 +1,8 @@
-{ lib, fetchCrate, rustPlatform }:
+{
+  lib,
+  fetchCrate,
+  rustPlatform,
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "b3sum";
@@ -15,8 +19,14 @@ rustPlatform.buildRustPackage rec {
     description = "BLAKE3 cryptographic hash function";
     mainProgram = "b3sum";
     homepage = "https://github.com/BLAKE3-team/BLAKE3/";
-    maintainers = with lib.maintainers; [ fpletz ivan ];
-    license = with lib.licenses; [ cc0 asl20 ];
+    maintainers = with lib.maintainers; [
+      fpletz
+      ivan
+    ];
+    license = with lib.licenses; [
+      cc0
+      asl20
+    ];
     changelog = "https://github.com/BLAKE3-team/BLAKE3/releases/tag/${version}";
   };
 }
