From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] added maintainer shit
Date: Sat, 11 Jan 2025 17:31:39 +0000
Message-ID: <372991.patch.ca45b903e99b@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/ca45b903e99bdcc01781195fdb93c0aa1e8085b0
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 3af310e19853..b942d291ca03 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -157,7 +157,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://warthunder.com/";
-    description = "Military Vehicle PVP simulator, tanks, planes, warships";
+    description = "Military Vehicle PVP simulator, tanks, planes, warships. Report bugs with this nix pacakge as an issue on github @https://github.com/Mephist0phel3s/nixpkgs/issues";
     platforms = platforms.linux;
   };
 }
