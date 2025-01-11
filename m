From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] x
Date: Sat, 11 Jan 2025 17:30:55 +0000
Message-ID: <372991.patch.66ee23ebef33@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/66ee23ebef335ed3462f467766ad218aebb5c66a
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index db16370190e6..3bb19b0108a7 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -27,9 +27,15 @@ let
         echo "DEBUG::: Directory exits, fucking good.."
     fi
     echo "Installing launcher, bpreport, and selfupdater scripts to the user directory"
-    install -m755 -D launcher "$ACES64_DIR/launcher"
-    install -m755 -D gaijin_selfupdater "$ACES64_DIR/gaijin_selfupdater"
-    install -m755 -D bpreport "$ACES64_DIR/bpreport"
+
+    install -m755 -D \
+    ../War-Thunder-086d99e/launcher "$ACES64_DIR/launcher"
+
+    install -m755 -D \
+    ../War-Thunder-086d99e/gaijin_selfupdater "$ACES64_DIR/gaijin_selfupdater"
+
+    install -m755 -D \
+    ../War-Thunder-086d99e/bpreport "$ACES64_DIR/bpreport"
 
     cp ca-bundle.crt "$ACES64_DIR/ca-bundle.crt"
     cp launcherr.dat "$ACES64_DIR/launcherr.dat"
