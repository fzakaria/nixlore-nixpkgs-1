From: "BirdeeHub" <birdee@localhost>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.lze: 0.8.0 -> 0.8.1
Date: Fri, 07 Mar 2025 21:22:00 +0000
Message-ID: <388044.patch.00fc1c8c2706@nixpkgs.nixlore.dev>
In-Reply-To: <388044@nixpkgs.nixlore.dev>
References: <388044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388044/commits/00fc1c8c2706e667e2f6394abd3f51faf1d9e2c9
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index c1d1958b0b59..7c4fdfebfb57 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -2590,14 +2590,14 @@ buildLuarocksPackage {
 lze = callPackage({ buildLuarocksPackage, fetchurl, fetchzip, luaOlder }:
 buildLuarocksPackage {
   pname = "lze";
-  version = "0.8.0-1";
+  version = "0.8.1-1";
   knownRockspec = (fetchurl {
-    url    = "mirror://luarocks/lze-0.8.0-1.rockspec";
-    sha256 = "05fjfmvnfpfbd1vbjvdadp4vzkz005la9gvqcgm7k3q9nkbp1hvg";
+    url    = "mirror://luarocks/lze-0.8.1-1.rockspec";
+    sha256 = "01pxnkijnsj7n66pni850m4x7i1jblrp7w1lw243ikl1di3dgggs";
   }).outPath;
   src = fetchzip {
-    url    = "https://github.com/BirdeeHub/lze/archive/v0.8.0.zip";
-    sha256 = "1hwar3ag52w6mm7dv0s8ymr8kp3qw8kl05w1vz3jvivyxbxc77l3";
+    url    = "https://github.com/BirdeeHub/lze/archive/v0.8.1.zip";
+    sha256 = "179djx0d5l6390x7pdim5bs0qg4jdgjnc4bnsks3yyl3sdscwa2l";
   };
 
   disabled = luaOlder "5.1";
