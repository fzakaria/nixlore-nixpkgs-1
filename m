From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] s
Date: Sat, 11 Jan 2025 17:30:42 +0000
Message-ID: <372991.patch.d8c9dac81c73@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/d8c9dac81c7300e2195a351053e44a43a18c8f69
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index aed6710dec9d..0aa8c08bb660 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -118,7 +118,7 @@ libPath = lib.makeLibraryPath [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib r
 
   desktopItem = makeDesktopItem {
     name = "War Thunder";
-    exec = "${acesx86_64}/bin/acesx86_64";
+    exec = "${acesx86_64}";
     icon = "launcher";
     desktopName = "War Thunder";
     genericName = "War Thunder";
