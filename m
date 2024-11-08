From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] luaPackages.rocks-nvim: 2.47.2-1 -> 2.47.3-1
Date: Fri, 08 Nov 2024 22:40:54 +0000
Message-ID: <354622.patch.65705422accb@nixpkgs.nixlore.dev>
In-Reply-To: <354622@nixpkgs.nixlore.dev>
References: <354622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354622/commits/65705422accb928ed54709db842440a975c0468b
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 5a74a11b0542..3f045a2ab6f4 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -4575,15 +4575,15 @@ final: prev: {
     }:
     buildLuarocksPackage {
       pname = "rocks.nvim";
-      version = "2.47.2-1";
+      version = "2.47.3-1";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/rocks.nvim-2.47.2-1.rockspec";
-          sha256 = "01h368ckrpdq8yrczb0lx6bmj3vv1hlj22y784p6isypxma5iyrf";
+          url = "mirror://luarocks/rocks.nvim-2.47.3-1.rockspec";
+          sha256 = "1a4bcbrmf77wdsly4czc21h3v4sdmpph4j1m263sfm0vdbrw1ny3";
         }).outPath;
       src = fetchzip {
-        url = "https://github.com/lumen-oss/rocks.nvim/archive/v2.47.2.zip";
-        sha256 = "1kzhn02zhydb0shha6lhb2ddqhbvldjhpk3h4fmr0kcfv7sf0r99";
+        url = "https://github.com/lumen-oss/rocks.nvim/archive/v2.47.3.zip";
+        sha256 = "0smk9vk402wxnx0fksl0dh3s0wa564d1szi5lgwsa9ywysld1nxs";
       };
 
       disabled = lua.luaversion != "5.1";
