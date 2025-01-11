From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] s
Date: Sat, 11 Jan 2025 17:30:59 +0000
Message-ID: <372991.patch.c2afb2c90ccb@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/c2afb2c90ccb931e8e6719da1eaa385bf8ea0baf
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 1aefa4fcb1da..3b8ffe4eef2e 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -7,8 +7,8 @@ let
 
   text = ''
     #!/bin/bash
-    export "STORE_PATH"="$(dirname "$(readlink -f "$(which launcher)")")"
-    echo "$STORE_PATH"
+    export "STORE_PATH"="$(dirname "$(readlink -f "$(which acesx86_64)")")"
+    echo "$STORE_PATH/../War-Thunder-086d99e"
     echo "DEBUG::: STORE_PATH = $STORE_PATH"
     echo "Check for home directory, create if not present."
     export ACES64_DIR=$HOME/.aces64/War-Thunder-086d99e/
@@ -29,13 +29,13 @@ let
     echo "Installing launcher, bpreport, and selfupdater scripts to the user directory"
 
     install -m755 -D \
-    "$STORE_PATH"/../War-Thunder-086d99e/launcher "$ACES64_DIR/launcher"
+    "$STORE_PATH"/launcher "$ACES64_DIR/launcher"
 
     install -m755 -D \
-    "$STORE_PATH"/../War-Thunder-086d99e/gaijin_selfupdater "$ACES64_DIR/gaijin_selfupdater"
+    "$STORE_PATH"/gaijin_selfupdater "$ACES64_DIR/gaijin_selfupdater"
 
     install -m755 -D \
-    "$STORE_PATH"/../War-Thunder-086d99e/bpreport "$ACES64_DIR/bpreport"
+    "$STORE_PATH"/bpreport "$ACES64_DIR/bpreport"
 
     cp ca-bundle.crt "$ACES64_DIR/ca-bundle.crt"
     cp launcherr.dat "$ACES64_DIR/launcherr.dat"
