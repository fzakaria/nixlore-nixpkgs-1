From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] s
Date: Sat, 11 Jan 2025 17:30:47 +0000
Message-ID: <372991.patch.4a5192714d97@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/4a5192714d9772c5330a4798c6c922faa0c025c2
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 3749ecd23dc0..1c7e42e3257b 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -115,8 +115,8 @@ libPath = lib.makeLibraryPath [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib r
     install -m755 -D launcher.ico $out/share/pixmaps/launcher.png
     echo "DEBUG::: Installing the fucking desktop file"
     mkdir -p "$out/share/applications"
-    cp -rf "${desktopItem}/share/applications"* "$out/share/applications"
-    if [ ! -f $out/share/applications/WarThunder.desktop ]; then
+    cp -rf "${desktopItem}/share/applications/War-Thunder.desktop" "$out/share/applications"
+    if [ ! -f $out/share/applications/War-Thunder.desktop ]; then
       echo "FATAL ERROR: DEBUG::: Fucking desktop file wasnt copied right again, breaking"
       exit 1
     else
@@ -127,7 +127,7 @@ libPath = lib.makeLibraryPath [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib r
 
 
   desktopItem = makeDesktopItem {
-    name = "War Thunder";
+    name = "War-Thunder";
     exec = acesx86_64;
     icon = "launcher";
     desktopName = "War Thunder";
