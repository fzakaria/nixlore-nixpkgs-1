From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] s
Date: Sat, 11 Jan 2025 17:31:15 +0000
Message-ID: <372991.patch.c03d951768b6@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/c03d951768b6a4180d27cb7f6bb1c2826e293400
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 89594565b725..06b258fd4c0c 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -39,12 +39,12 @@ let
     install -m755 -D \
     "$STORE_PATH"/War-Thunder-086d99e/bpreport "$ACES64_DIR/bpreport"
 
-    cp ca-bundle.crt "$ACES64_DIR/ca-bundle.crt"
-    cp launcherr.dat "$ACES64_DIR/launcherr.dat"
-    cp libsciter-gtk.so "$ACES64_DIR/libsciter-gtk.so"
-    cp libsteam_api.so "$ACES64_DIR/libsteam_api.so"
-    cp package.blk "$ACES64_DIR/package.blk"
-    cp yupartner.blk "$ACES64_DIR/yupartner.blk"
+    cp -f "$STORE_PATH"/War-Thunder-086d99e/ca-bundle.crt "$ACES64_DIR/ca-bundle.crt"
+    cp -f "$STORE_PATH"/War-Thunder-086d99e/launcherr.dat "$ACES64_DIR/launcherr.dat"
+    cp -f "$STORE_PATH"/War-Thunder-086d99e/libsciter-gtk.so "$ACES64_DIR/libsciter-gtk.so"
+    cp -f "$STORE_PATH"/War-Thunder-086d99e/libsteam_api.so "$ACES64_DIR/libsteam_api.so"
+    cp -f "$STORE_PATH"/War-Thunder-086d99e/package.blk "$ACES64_DIR/package.blk"
+    cp -f "$STORE_PATH"/War-Thunder-086d99e/yupartner.blk "$ACES64_DIR/yupartner.blk"
 
 
 
