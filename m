From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua5_4: 5.4.6 -> 5.4.7
Date: Sun, 21 Jul 2024 06:26:44 +0000
Message-ID: <328839.patch.69ba3f70eb4e@nixpkgs.nixlore.dev>
In-Reply-To: <328839@nixpkgs.nixlore.dev>
References: <328839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328839/commits/69ba3f70eb4ed48e21fa5ef0ea90133e7b7c0d0f
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://www.lua.org/work/diffs-lua-5.4.6-lua-5.4.7.html
---
 pkgs/development/interpreters/lua-5/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/default.nix b/pkgs/development/interpreters/lua-5/default.nix
index a7587dafe392..7f1e5ccb7313 100644
--- a/pkgs/development/interpreters/lua-5/default.nix
+++ b/pkgs/development/interpreters/lua-5/default.nix
@@ -81,8 +81,8 @@ in
 rec {
   lua5_4 = callPackage ./interpreter.nix {
     self = lua5_4;
-    version = "5.4.6";
-    hash = "sha256-fV6huctqoLWco93hxq3LV++DobqOVDLA7NBr9DmzrYg=";
+    version = "5.4.7";
+    hash = "sha256-n79eKO+GxphY9tPTTszDLpEcGii0Eg/z6EqqcM+/HjA=";
     makeWrapper = makeBinaryWrapper;
     inherit passthruFun;
 
