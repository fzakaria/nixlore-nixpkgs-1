From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] s
Date: Sat, 11 Jan 2025 17:31:09 +0000
Message-ID: <372991.patch.adc5fb5bb6ba@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/adc5fb5bb6ba4e24820600937c8d758fa5497287
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 18e5038b8757..3c5474a6dd8d 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -7,7 +7,7 @@ let
 
   text = ''
     #!/bin/bash
-    export "STORE_PATH"="dirname $(dirname "$(readlink -f "$(which launcher)")")"
+    export "STORE_PATH"="dirname $(dirname $(dirname "$(readlink -f "$(which launcher)")")")")"
     echo "$STORE_PATH"
     echo "DEBUG::: STORE_PATH = $STORE_PATH"
     echo "Check for home directory, create if not present."
@@ -35,7 +35,7 @@ let
     "$STORE_PATH"/War-Thunder-086d99e/gaijin_selfupdater "$ACES64_DIR/gaijin_selfupdater"
 
     install -m755 -D \
-    "$STORE_PATH"/War-Thunder-086d99e/bpreport "$ACES64_DIR/bpreport"
+    "$STORE_PATH"../War-Thunder-086d99e/bpreport "$ACES64_DIR/bpreport"
 
     cp ca-bundle.crt "$ACES64_DIR/ca-bundle.crt"
     cp launcherr.dat "$ACES64_DIR/launcherr.dat"
