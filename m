From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] Removed line, testing something
Date: Sat, 11 Jan 2025 17:31:16 +0000
Message-ID: <372991.patch.a87983ef4973@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/a87983ef4973c1cac36427d2049a5a6ec5ed5d2d
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 06b258fd4c0c..6447dfe1c5af 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -123,7 +123,6 @@ libPath = lib.makeLibraryPath [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib r
     install -m755 -D launcher.ico $out/share/pixmaps/launcher.png
     echo "DEBUG::: Installing the fucking desktop file"
     mkdir -p "$out/share/applications"
-    cp -rf "${desktopItem}/share/applications/War-Thunder.desktop" "$out/share/applications"
     if [ ! -f $out/share/applications/War-Thunder.desktop ]; then
       echo "FATAL ERROR: DEBUG::: Fucking desktop file wasnt copied right again, breaking"
       exit 1
