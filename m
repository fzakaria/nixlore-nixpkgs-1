From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] s
Date: Sat, 11 Jan 2025 17:30:50 +0000
Message-ID: <372991.patch.9d792490d2bb@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/9d792490d2bb593aea4c547dde48133f271d9d4c
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 4df687da3b23..00c5b49b2419 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -28,6 +28,7 @@ let
     fi
     echo "Installing launcher, bpreport, and selfupdater scripts to the user directory"
     install -m755 -D launcher "$ACES64_DIR/launcher"
+    install -m755 -D launcher "$out/bin/launcher"
     install -m755 -D gaijin_selfupdater "$ACES64_DIR/gaijin_selfupdater"
     install -m755 -D bpreport "$ACES64_DIR/bpreport"
 
