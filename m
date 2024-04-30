From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.sqlmodel: 0.0.16 -> 0.0.18
Date: Tue, 30 Apr 2024 08:24:30 +0000
Message-ID: <307948.patch.0a2cb5334030@nixpkgs.nixlore.dev>
In-Reply-To: <307948@nixpkgs.nixlore.dev>
References: <307948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307948/commits/0a2cb53340304781dda784d48d5008941539aa51
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tiangolo/sqlmodel/releases/tag/0.0.18
---
 pkgs/development/python-modules/sqlmodel/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/sqlmodel/default.nix b/pkgs/development/python-modules/sqlmodel/default.nix
index 8e657920dfb6..131022b7f9d0 100644
--- a/pkgs/development/python-modules/sqlmodel/default.nix
+++ b/pkgs/development/python-modules/sqlmodel/default.nix
@@ -3,7 +3,7 @@
 , dirty-equals
 , fastapi
 , fetchFromGitHub
-, poetry-core
+, pdm-backend
 , pydantic
 , pytest-asyncio
 , pytest7CheckHook
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "sqlmodel";
-  version = "0.0.16";
+  version = "0.0.18";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -22,11 +22,11 @@ buildPythonPackage rec {
     owner = "tiangolo";
     repo = "sqlmodel";
     rev = "refs/tags/${version}";
-    hash = "sha256-hDJcekn0ExYUCs8kBZkJzsWqXsB/cI6RbW3EhRCCioM=";
+    hash = "sha256-2ens+wEFJThccBTBeBy8j1AzKJtebg3dJTGG6+Cpt+Q=";
   };
 
   build-system = [
-    poetry-core
+    pdm-backend
   ];
 
   dependencies = [
