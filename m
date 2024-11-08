From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] luaPackages.rocks-nvim: 2.47.3-1 -> 2.47.4-1
Date: Fri, 08 Nov 2024 22:41:27 +0000
Message-ID: <354622.patch.3946fd58bb2b@nixpkgs.nixlore.dev>
In-Reply-To: <354622@nixpkgs.nixlore.dev>
References: <354622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354622/commits/3946fd58bb2bac1f1505ba8426c082a5352b44d1
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 3f045a2ab6f4..2232c1e45cd3 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -4575,15 +4575,15 @@ final: prev: {
     }:
     buildLuarocksPackage {
       pname = "rocks.nvim";
-      version = "2.47.3-1";
+      version = "2.47.4-1";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/rocks.nvim-2.47.3-1.rockspec";
-          sha256 = "1a4bcbrmf77wdsly4czc21h3v4sdmpph4j1m263sfm0vdbrw1ny3";
+          url = "mirror://luarocks/rocks.nvim-2.47.4-1.rockspec";
+          sha256 = "0wc3ddd926qq186yvsh5ylyxygr1wg5a72p1ch4d8hrgnddpb3ii";
         }).outPath;
       src = fetchzip {
-        url = "https://github.com/lumen-oss/rocks.nvim/archive/v2.47.3.zip";
-        sha256 = "0smk9vk402wxnx0fksl0dh3s0wa564d1szi5lgwsa9ywysld1nxs";
+        url = "https://github.com/lumen-oss/rocks.nvim/archive/v2.47.4.zip";
+        sha256 = "1gzy55m1d86wg5skf6pczd9d6wxrmh9bly32asw6rbs6k4fz0lpb";
       };
 
       disabled = lua.luaversion != "5.1";
