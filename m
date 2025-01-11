From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] s
Date: Sat, 11 Jan 2025 17:31:27 +0000
Message-ID: <372991.patch.a5c46921c16a@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/a5c46921c16a02fc9a64d6f9bd44cab6cb1cb30f
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 5fb7ec3aa210..10c9fe5e8899 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -121,13 +121,6 @@ libPath = lib.makeLibraryPath [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib r
     install -m755 -D launcher.ico $out/share/pixmaps/launcher.png
     echo "DEBUG::: Installing the fucking desktop file"
     mkdir -p "$out/share/applications"
-#    cp -rf "${desktopItem}/share/applications/War-Thunder.desktop" "$out/share/applications"
-#    if [ ! -f $out/share/applications/War-Thunder.desktop ]; then
-#      echo "FATAL ERROR: DEBUG::: Fucking desktop file wasnt copied right again, breaking"
-#      exit 1
-#    else
-#      echo "INFO: desktop file installed."
-#    fi
     echo "INFO: Skpipping cp -rf desktopItem"
     echo "INFO: sym linking aces to WarThunder for purposes of desktop execution."
     ln -s ${acesx86_64}/bin/acesx86_64 $out/bin/WarThunder
