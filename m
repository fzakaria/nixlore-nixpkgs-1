From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.lualine-nvim: update on 2025-03-31
Date: Mon, 31 Mar 2025 15:23:33 +0000
Message-ID: <394945.patch.7595aa9df94f@nixpkgs.nixlore.dev>
In-Reply-To: <394945@nixpkgs.nixlore.dev>
References: <394945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394945/commits/7595aa9df94f13761d05a79824e2d62734c184d1
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 8b341ee09ef1..7dfeff0d3b32 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -1952,13 +1952,13 @@ buildLuarocksPackage {
   version = "scm-1";
   knownRockspec = (fetchurl {
     url    = "mirror://luarocks/lualine.nvim-scm-1.rockspec";
-    sha256 = "0ry9k3rs9msi6zd7nmd0cij0ghrxikwn4508i11xg9azpzhjzvn7";
+    sha256 = "0ryds8vr73p6xkfwrrbxbd01hawxdc0g9zphi6vb79hbnrdnbbq0";
   }).outPath;
   src = fetchFromGitHub {
     owner = "nvim-lualine";
     repo = "lualine.nvim";
-    rev = "f4f791f67e70d378a754d02da068231d2352e5bc";
-    hash = "sha256-uAxe3UdNUVfdpQcKvGvQ/E2blGksvMPlTBfEOtgeVYo=";
+    rev = "1517caa8fff05e4b4999857319d3b0609a7f57fa";
+    hash = "sha256-DAYRf8JIty6W78JXBSyfnyCryUUYX+QrsHSAlcOk7Fc=";
   };
 
   disabled = luaOlder "5.1";
