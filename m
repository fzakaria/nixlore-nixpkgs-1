From: "dagadtwok" <41807270+dagadtwok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pyorveil: Removed whitespaces
Date: Thu, 13 Mar 2025 20:55:09 +0000
Message-ID: <389645.patch.909e0462c860@nixpkgs.nixlore.dev>
In-Reply-To: <389645@nixpkgs.nixlore.dev>
References: <389645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389645/commits/909e0462c8607d88e33be4ef032028afd6eecc8b
X-GitHub-Login: dagadtwok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/pyroveil/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/games/pyroveil/default.nix b/pkgs/tools/games/pyroveil/default.nix
index 83369cbd248b..6fb4b1001d71 100644
--- a/pkgs/tools/games/pyroveil/default.nix
+++ b/pkgs/tools/games/pyroveil/default.nix
@@ -1,4 +1,4 @@
-{ 
+{
     stdenv,
     cmake,
     lib,
@@ -27,12 +27,12 @@ stdenv.mkDerivation {
     };
   });
 
-  nativeBuildInputs = [ 
-    cmake 
-    ninja 
-    gcc 
-    git 
-    python311  
+  nativeBuildInputs = [
+    cmake
+    ninja
+    gcc
+    git
+    python311
   ];
   
   cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
