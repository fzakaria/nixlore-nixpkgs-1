From: "BirdeeHub" <birdee@localhost>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.lze: 0.8.1 -> 0.9.1
Date: Fri, 21 Mar 2025 10:55:47 +0000
Message-ID: <391813.patch.cc3821d4b8a3@nixpkgs.nixlore.dev>
In-Reply-To: <391813@nixpkgs.nixlore.dev>
References: <391813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391813/commits/cc3821d4b8a32afecfb105d8c16dc6d00d517d42
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 70671a35ce94..269df0eca930 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -2590,14 +2590,14 @@ buildLuarocksPackage {
 lze = callPackage({ buildLuarocksPackage, fetchurl, fetchzip, luaOlder }:
 buildLuarocksPackage {
   pname = "lze";
-  version = "0.8.1-1";
+  version = "0.9.1-1";
   knownRockspec = (fetchurl {
-    url    = "mirror://luarocks/lze-0.8.1-1.rockspec";
-    sha256 = "01pxnkijnsj7n66pni850m4x7i1jblrp7w1lw243ikl1di3dgggs";
+    url    = "mirror://luarocks/lze-0.9.1-1.rockspec";
+    sha256 = "1w4pdacfnfwi94gmrhd13xp81bx14ggxixc1h95h47hcv5cf27p9";
   }).outPath;
   src = fetchzip {
-    url    = "https://github.com/BirdeeHub/lze/archive/v0.8.1.zip";
-    sha256 = "179djx0d5l6390x7pdim5bs0qg4jdgjnc4bnsks3yyl3sdscwa2l";
+    url    = "https://github.com/BirdeeHub/lze/archive/v0.9.1.zip";
+    sha256 = "1zs79rjkayfm45gdgfw8r2962apl2cr8vyq7h51cffrljldhkb58";
   };
 
   disabled = luaOlder "5.1";
