From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] python312Packages.ipyniivue: 2.0.1 -> 2.1.0
Date: Thu, 05 Dec 2024 14:28:19 +0000
Message-ID: <362093.patch.c5d63bfb9b03@nixpkgs.nixlore.dev>
In-Reply-To: <362093@nixpkgs.nixlore.dev>
References: <362093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362093/commits/c5d63bfb9b03ddf77025820a2c9631ea29e13eb9
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/niivue/ipyniivue/compare/v2.0.1...v2.1.0

Changelog: https://github.com/niivue/ipyniivue/releases/tag/2.1.0
---
 pkgs/development/python-modules/ipyniivue/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ipyniivue/default.nix b/pkgs/development/python-modules/ipyniivue/default.nix
index 58e9e0829bab..cdc0a1d2308d 100644
--- a/pkgs/development/python-modules/ipyniivue/default.nix
+++ b/pkgs/development/python-modules/ipyniivue/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "ipyniivue";
-  version = "2.0.1";
+  version = "2.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -23,13 +23,13 @@ buildPythonPackage rec {
     owner = "niivue";
     repo = "ipyniivue";
     rev = "v${version}";
-    hash = "sha256-6DZmHVVxJspjUhJ9pzTmTvwAnQfvTp8OL2xZONz2XbU=";
+    hash = "sha256-rgScBBJ0Jqr5REZ+YFJcKwWcV33RzJ/sn6RqTL/limo=";
   };
 
   npmDeps = fetchNpmDeps {
     name = "${pname}-${version}-npm-deps";
     inherit src;
-    hash = "sha256-ZJRBGMNn5clxMavimfl6Jwqf7M2pRo+WLne0gUWOiJ8=";
+    hash = "sha256-3IR2d4/i/e1dRlvKN21XnadUfx2lP5SuToQJ9tMhzp4=";
   };
 
   # We do not need the build hooks, because we do not need to
