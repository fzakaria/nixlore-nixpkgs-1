From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.lz-n: 1.4.3 -> 1.4.4
Date: Fri, 09 Aug 2024 10:57:05 +0000
Message-ID: <333418.patch.72beb6b06690@nixpkgs.nixlore.dev>
In-Reply-To: <333418@nixpkgs.nixlore.dev>
References: <333418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333418/commits/72beb6b06690bb2c7f43c1d58b9ed4dd726b0f38
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index e99fd42b854e..7ae58734e63f 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -2443,14 +2443,14 @@ buildLuarocksPackage {
 lz-n = callPackage({ buildLuarocksPackage, fetchurl, fetchzip, luaOlder }:
 buildLuarocksPackage {
   pname = "lz.n";
-  version = "1.4.3-1";
+  version = "1.4.4-1";
   knownRockspec = (fetchurl {
-    url    = "mirror://luarocks/lz.n-1.4.3-1.rockspec";
-    sha256 = "09nxw0yqqgg4i04fqs0q3c17b3grhz71irr1105m4gms9a292j4v";
+    url    = "mirror://luarocks/lz.n-1.4.4-1.rockspec";
+    sha256 = "15sslyvzwkfj3mz6z9by7slj063vxj52pyx9y7xqjsrrq1s54446";
   }).outPath;
   src = fetchzip {
-    url    = "https://github.com/nvim-neorocks/lz.n/archive/v1.4.3.zip";
-    sha256 = "11ic8hylck3dvlp6d9kzblingbi167j2kcid155x4hpc2hhqf2aj";
+    url    = "https://github.com/nvim-neorocks/lz.n/archive/v1.4.4.zip";
+    sha256 = "0aiqyybjhn2y4zzgr8lqvlvky2sr7fgp8nw4sh65pwki139ky2qh";
   };
 
   disabled = luaOlder "5.1";
