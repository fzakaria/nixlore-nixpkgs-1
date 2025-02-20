From: "BirdeeHub" <birdee@localhost>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.lzextras: 0.1.19 -> 0.2.1
Date: Thu, 20 Feb 2025 01:51:53 +0000
Message-ID: <383532.patch.d5f68245764e@nixpkgs.nixlore.dev>
In-Reply-To: <383532@nixpkgs.nixlore.dev>
References: <383532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383532/commits/d5f68245764eb40682c33e8de15e50d2b53ae6ad
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 6362b2a2642f..7f1884d996ed 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -2588,14 +2588,14 @@ buildLuarocksPackage {
 lzextras = callPackage({ buildLuarocksPackage, fetchurl, fetchzip, luaOlder }:
 buildLuarocksPackage {
   pname = "lzextras";
-  version = "0.1.19-1";
+  version = "0.2.1-1";
   knownRockspec = (fetchurl {
-    url    = "mirror://luarocks/lzextras-0.1.19-1.rockspec";
-    sha256 = "1wdkikn246b25c8j6984nz0c7fr6vz4rbjfl4wq4785jkf4k95mc";
+    url    = "mirror://luarocks/lzextras-0.2.1-1.rockspec";
+    sha256 = "0xlmi6rg7nac0z4xwdj6b4rvbd5x7cgfd1wviag11ksh6h26nibf";
   }).outPath;
   src = fetchzip {
-    url    = "https://github.com/BirdeeHub/lzextras/archive/v0.1.19.zip";
-    sha256 = "0hq5939lygmi8i8rhqhxsjr98aixrlr7m2sb0kxppca6pb18g38c";
+    url    = "https://github.com/BirdeeHub/lzextras/archive/v0.2.1.zip";
+    sha256 = "0b6qp70ypkjizknhpbrfs9qx8za77ygfnpmrm7zz2pl8rx500nar";
   };
 
   disabled = luaOlder "5.1";
