From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python3Packages.sanic: 24.6.0 -> 24.12.0
Date: Wed, 22 Jan 2025 11:43:57 +0000
Message-ID: <375797.patch.55c8726999f1@nixpkgs.nixlore.dev>
In-Reply-To: <375797@nixpkgs.nixlore.dev>
References: <375797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375797/commits/55c8726999f1e1393145f1c7e93854fbaa9eb34a
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sanic-org/sanic/releases/tag/v24.12.0
---
 pkgs/development/python-modules/sanic/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
index 07c269ee2b97..d7d8f1a111a4 100644
--- a/pkgs/development/python-modules/sanic/default.nix
+++ b/pkgs/development/python-modules/sanic/default.nix
@@ -28,7 +28,7 @@
 
 buildPythonPackage rec {
   pname = "sanic";
-  version = "24.6.0";
+  version = "24.12.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -37,7 +37,7 @@ buildPythonPackage rec {
     owner = "sanic-org";
     repo = "sanic";
     tag = "v${version}";
-    hash = "sha256-AviYqdr+r5ya4mFJKGUatBsaMMmCQGqE3YtDJwTuaY0=";
+    hash = "sha256-17Nr0iNeZC1sHm0JETIufdMVqrhORts1WxCh8cukCKg=";
   };
 
   build-system = [ setuptools ];
@@ -155,7 +155,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Web server and web framework";
     homepage = "https://github.com/sanic-org/sanic/";
-    changelog = "https://github.com/sanic-org/sanic/releases/tag/v${version}";
+    changelog = "https://github.com/sanic-org/sanic/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = [ ];
     mainProgram = "sanic";
