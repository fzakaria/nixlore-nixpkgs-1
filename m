From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: fix pythonImportsCheck typos
Date: Sat, 17 May 2025 23:43:49 +0000
Message-ID: <408197.patch.147b034bf17b@nixpkgs.nixlore.dev>
In-Reply-To: <408197@nixpkgs.nixlore.dev>
References: <408197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408197/commits/147b034bf17b6af177d88d9132303cf810bf47c0
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-alembic/default.nix       | 2 +-
 pkgs/development/python-modules/granian/default.nix             | 2 +-
 pkgs/development/python-modules/polyfactory/default.nix         | 2 +-
 pkgs/development/python-modules/test-results-parser/default.nix | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/flask-alembic/default.nix b/pkgs/development/python-modules/flask-alembic/default.nix
index 7f4a80db80c4..51221b306a66 100644
--- a/pkgs/development/python-modules/flask-alembic/default.nix
+++ b/pkgs/development/python-modules/flask-alembic/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage rec {
     flask-sqlalchemy-lite
   ];
 
-  pythonImportChecks = [ "flask_alembic" ];
+  pythonImportsCheck = [ "flask_alembic" ];
 
   meta = with lib; {
     # https://github.com/pallets-eco/flask-alembic/issues/47
diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
index de15cffd2dd5..58e6159705d9 100644
--- a/pkgs/development/python-modules/granian/default.nix
+++ b/pkgs/development/python-modules/granian/default.nix
@@ -71,7 +71,7 @@ buildPythonPackage rec {
 
   pytestFlagsArray = [ "tests/" ];
 
-  pythonImportCheck = [ "granian" ];
+  pythonImportsCheck = [ "granian" ];
 
   versionCheckProgramArg = "--version";
 
diff --git a/pkgs/development/python-modules/polyfactory/default.nix b/pkgs/development/python-modules/polyfactory/default.nix
index cf306e040710..0acf5cb29c32 100644
--- a/pkgs/development/python-modules/polyfactory/default.nix
+++ b/pkgs/development/python-modules/polyfactory/default.nix
@@ -53,7 +53,7 @@ buildPythonPackage rec {
     "test_type_alias"
   ];
 
-  pythonImporeCheck = [ "polyfactory" ];
+  pythonImportsCheck = [ "polyfactory" ];
 
   meta = {
     homepage = "https://polyfactory.litestar.dev/";
diff --git a/pkgs/development/python-modules/test-results-parser/default.nix b/pkgs/development/python-modules/test-results-parser/default.nix
index 6b651447ca66..f7c064af89af 100644
--- a/pkgs/development/python-modules/test-results-parser/default.nix
+++ b/pkgs/development/python-modules/test-results-parser/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     maturinBuildHook
   ];
 
-  pythonImpotsCheck = [
+  pythonImportsCheck = [
     "test_results_parser"
   ];
 
