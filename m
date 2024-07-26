From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkdocs-awesome-pages-plugin: 2.9.2 -> 2.9.3
Date: Fri, 26 Jul 2024 08:04:22 +0000
Message-ID: <330113.patch.a9f50264491b@nixpkgs.nixlore.dev>
In-Reply-To: <330113@nixpkgs.nixlore.dev>
References: <330113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330113/commits/a9f50264491bef609337702a3ef2ec0ce3b3681c
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #329191
---
 .../mkdocs-awesome-pages-plugin/default.nix              | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-awesome-pages-plugin/default.nix b/pkgs/development/python-modules/mkdocs-awesome-pages-plugin/default.nix
index f7bf173400dd..8799dfcd380a 100644
--- a/pkgs/development/python-modules/mkdocs-awesome-pages-plugin/default.nix
+++ b/pkgs/development/python-modules/mkdocs-awesome-pages-plugin/default.nix
@@ -14,7 +14,7 @@
 }:
 buildPythonPackage rec {
   pname = "mkdocs-awesome-pages-plugin";
-  version = "2.9.2";
+  version = "2.9.3";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "lukasgeiter";
     repo = "mkdocs-awesome-pages-plugin";
     rev = "refs/tags/v${version}";
-    hash = "sha256-pYyZ84eNrslxgLSBr3teQqmV7hA+LHwJ+Z99QgPdh6U=";
+    hash = "sha256-jDPoMAJ20n9bQu11CRNvKLQthRUh3+jR6t+fM3+vGzY=";
   };
 
   propagatedBuildInputs = [
@@ -41,11 +41,6 @@ buildPythonPackage rec {
     importlib-metadata
   ];
 
-  disabledTestPaths = [
-    # requires "generatedfiles" mkdocs plugin
-    "mkdocs_awesome_pages_plugin/tests/e2e/test_gen_files.py"
-  ];
-
   meta = with lib; {
     description = "An MkDocs plugin that simplifies configuring page titles and their order";
     homepage = "https://github.com/lukasgeiter/mkdocs-awesome-pages-plugin";
