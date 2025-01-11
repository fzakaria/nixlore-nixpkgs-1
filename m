From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] s
Date: Sat, 11 Jan 2025 17:30:43 +0000
Message-ID: <372991.patch.f1b2e7d38a9a@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/f1b2e7d38a9ac59f2f512964fd7f10c2b7cace3c
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 0aa8c08bb660..5f6b49df565d 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -118,7 +118,7 @@ libPath = lib.makeLibraryPath [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib r
 
   desktopItem = makeDesktopItem {
     name = "War Thunder";
-    exec = "${acesx86_64}";
+    exec = acesx86_64;
     icon = "launcher";
     desktopName = "War Thunder";
     genericName = "War Thunder";
