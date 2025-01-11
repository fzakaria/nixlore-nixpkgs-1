From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] s
Date: Sat, 11 Jan 2025 17:30:58 +0000
Message-ID: <372991.patch.910c9d11a9a0@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/910c9d11a9a09cea929231f0258a569ddf33b9c0
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 3b45613583b3..1aefa4fcb1da 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -29,13 +29,13 @@ let
     echo "Installing launcher, bpreport, and selfupdater scripts to the user directory"
 
     install -m755 -D \
-    $STORE_PATH/../War-Thunder-086d99e/launcher "$ACES64_DIR/launcher"
+    "$STORE_PATH"/../War-Thunder-086d99e/launcher "$ACES64_DIR/launcher"
 
     install -m755 -D \
-    $STORE_PATH/../War-Thunder-086d99e/gaijin_selfupdater "$ACES64_DIR/gaijin_selfupdater"
+    "$STORE_PATH"/../War-Thunder-086d99e/gaijin_selfupdater "$ACES64_DIR/gaijin_selfupdater"
 
     install -m755 -D \
-    $STORE_PATH/../War-Thunder-086d99e/bpreport "$ACES64_DIR/bpreport"
+    "$STORE_PATH"/../War-Thunder-086d99e/bpreport "$ACES64_DIR/bpreport"
 
     cp ca-bundle.crt "$ACES64_DIR/ca-bundle.crt"
     cp launcherr.dat "$ACES64_DIR/launcherr.dat"
