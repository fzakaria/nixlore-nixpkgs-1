From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] python3Packages.typical: 2.8.1 -> 2.9.0
Date: Sun, 29 Sep 2024 16:52:35 +0000
Message-ID: <345326.patch.d86a199d37d3@nixpkgs.nixlore.dev>
In-Reply-To: <345326@nixpkgs.nixlore.dev>
References: <345326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345326/commits/d86a199d37d3f554c6b654199d4a2cf6cc1d560a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/seandstewart/typical/releases/tag/v2.9.0
---
 pkgs/development/python-modules/typical/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/typical/default.nix b/pkgs/development/python-modules/typical/default.nix
index 357bb8d1094a..d222c05650dd 100644
--- a/pkgs/development/python-modules/typical/default.nix
+++ b/pkgs/development/python-modules/typical/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "typical";
-  version = "2.8.1";
+  version = "2.9.0";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "seandstewart";
     repo = "typical";
     rev = "refs/tags/v${version}";
-    hash = "sha256-2t9Jhdy9NmYBNzdtjjgUnoK2RDEUsAvDkYMcBRzEcmI=";
+    hash = "sha256-RS4hJ7NufClroRPRO3EyHwDaMgg0s0F7D/mqcBr8O18=";
   };
 
   pythonRelaxDeps = [ "pendulum" ];
