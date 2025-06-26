From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] luaPackages.lze: 0.11.3-1 -> 0.11.4-1
Date: Thu, 26 Jun 2025 23:06:08 +0000
Message-ID: <420370.patch.9d3ddc35a189@nixpkgs.nixlore.dev>
In-Reply-To: <420370@nixpkgs.nixlore.dev>
References: <420370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420370/commits/9d3ddc35a189d5f88e607f7296c002a5a7671988
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 49248b3f7c1b..32b3c812dd3b 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -3596,15 +3596,15 @@ final: prev: {
     }:
     buildLuarocksPackage {
       pname = "lze";
-      version = "0.11.3-1";
+      version = "0.11.4-1";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/lze-0.11.3-1.rockspec";
-          sha256 = "1x7iix9ipnf34fp2bmnv6lzjyznw6hbqgm7ai72jhx78m7n0hcnf";
+          url = "mirror://luarocks/lze-0.11.4-1.rockspec";
+          sha256 = "1gj3isq6d3zp99y5zsiq64s2kszhvscg74hm0s0mnsj6sg7zbqm1";
         }).outPath;
       src = fetchzip {
-        url = "https://github.com/BirdeeHub/lze/archive/v0.11.3.zip";
-        sha256 = "1p88lghirbvffzqlmgbisaqhh8l2fzq2bdi7av4r6xnkac43m462";
+        url = "https://github.com/BirdeeHub/lze/archive/v0.11.4.zip";
+        sha256 = "1zmda6qvjc9dd7dpz6gl8qmn8bnknazklb59bzxn95pz6n89fry0";
       };
 
       disabled = luaOlder "5.1";
