From: "BirdeeHub" <birdee@localhost>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.lze: 0.6.3 -> 0.7.0
Date: Wed, 05 Feb 2025 01:30:19 +0000
Message-ID: <379460.patch.f15746f7fa96@nixpkgs.nixlore.dev>
In-Reply-To: <379460@nixpkgs.nixlore.dev>
References: <379460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379460/commits/f15746f7fa961fea2417f59887658c4453c36755
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added lze.remove_handlers(handler_names)

so that you can remove handlers by name rather than
removing all of them and adding the ones you want back.
---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index ed1509637d22..778ef56a9779 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -2565,14 +2565,14 @@ buildLuarocksPackage {
 lze = callPackage({ buildLuarocksPackage, fetchurl, fetchzip, luaOlder }:
 buildLuarocksPackage {
   pname = "lze";
-  version = "0.6.3-1";
+  version = "0.7.0-1";
   knownRockspec = (fetchurl {
-    url    = "mirror://luarocks/lze-0.6.3-1.rockspec";
-    sha256 = "1g1snlzpqkmb3wlahdz2zd2ivrz1kqvszriznix612ziwd6i9iij";
+    url    = "mirror://luarocks/lze-0.7.0-1.rockspec";
+    sha256 = "1qrrn96v13paw57vm783yvgzbfr3pj5j8qfi6qf0b72f27b8sxlh";
   }).outPath;
   src = fetchzip {
-    url    = "https://github.com/BirdeeHub/lze/archive/v0.6.3.zip";
-    sha256 = "02rjd1z4dznacn9m8smd141qaml9jyfgbgyb3vrxnx8irh50mbzl";
+    url    = "https://github.com/BirdeeHub/lze/archive/v0.7.0.zip";
+    sha256 = "1r44fxgl4327l0czq6rp80hf6hy7vp3qfqcamx59hw5zgi5hymv1";
   };
 
   disabled = luaOlder "5.1";
