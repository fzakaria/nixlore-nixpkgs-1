From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.lz-n: 2.8.0 -> 2.8.1
Date: Tue, 15 Oct 2024 14:48:50 +0000
Message-ID: <348801.patch.eaca3ef73712@nixpkgs.nixlore.dev>
In-Reply-To: <348801@nixpkgs.nixlore.dev>
References: <348801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348801/commits/eaca3ef73712fc9bc96c1b9e81c53c979857e584
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 05aaec882132..b44528cdc621 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -2492,14 +2492,14 @@ buildLuarocksPackage {
 lz-n = callPackage({ buildLuarocksPackage, fetchurl, fetchzip, luaOlder }:
 buildLuarocksPackage {
   pname = "lz.n";
-  version = "2.8.0-1";
+  version = "2.8.1-1";
   knownRockspec = (fetchurl {
-    url    = "mirror://luarocks/lz.n-2.8.0-1.rockspec";
-    sha256 = "0mkplfgsnlsc1xjcxxx349bi0h28rgri46hb514xicaqi48jvd8q";
+    url    = "mirror://luarocks/lz.n-2.8.1-1.rockspec";
+    sha256 = "0i3iwzzsm66fgy9cak8b6hq36cfhywqdngwzxdyj9k03bpzhdiyc";
   }).outPath;
   src = fetchzip {
-    url    = "https://github.com/nvim-neorocks/lz.n/archive/v2.8.0.zip";
-    sha256 = "18p7zwns44b29pkm3iwh0wsdx1227ja1vww6g13m7gcsvn0h2pgw";
+    url    = "https://github.com/nvim-neorocks/lz.n/archive/v2.8.1.zip";
+    sha256 = "1qwzxl8lzf6gh66zhfbi7q6wav00vnvai0sz8w7aiix7q1jrsl1q";
   };
 
   disabled = luaOlder "5.1";
