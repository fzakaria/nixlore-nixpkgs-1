From: "BirdeeHub" <robindbor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimPlugins.lze: 1.7.0 -> 1.8.4
Date: Tue, 20 Aug 2024 14:01:17 +0000
Message-ID: <336067.patch.f6fbb19b856c@nixpkgs.nixlore.dev>
In-Reply-To: <336067@nixpkgs.nixlore.dev>
References: <336067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336067/commits/f6fbb19b856c058dde9711c9511d829594a4c2ad
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 1a8d92dff1b7..ecc27c928831 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -2492,14 +2492,14 @@ buildLuarocksPackage {
 lze = callPackage({ buildLuarocksPackage, fetchurl, fetchzip, luaOlder }:
 buildLuarocksPackage {
   pname = "lze";
-  version = "1.7.0-1";
+  version = "1.8.4-1";
   knownRockspec = (fetchurl {
-    url    = "mirror://luarocks/lze-1.7.0-1.rockspec";
-    sha256 = "1gv8kwsz0wy3cqcdgcakswa6l49rsz7p2kjn6vmffpyizak09ywx";
+    url    = "mirror://luarocks/lze-1.8.4-1.rockspec";
+    sha256 = "1l2mvx6maapl9wpzrv3ijw8ala5ggniq9xpl5hyjrnn35l99pa8h";
   }).outPath;
   src = fetchzip {
-    url    = "https://github.com/BirdeeHub/lze/archive/v1.7.0.zip";
-    sha256 = "14964xhhrzs9nhn4q2vbcx42y0ys4iqkjb2rfdhfvg4f9kkk5sjk";
+    url    = "https://github.com/BirdeeHub/lze/archive/v1.8.4.zip";
+    sha256 = "0a8n258rjwapyl88qmxjzx80xw6xd0sws6047k7cvggyhw8fgp3a";
   };
 
   disabled = luaOlder "5.1";
