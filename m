From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.jupysql-plugin: 0.4.4 -> 0.4.5
Date: Fri, 04 Oct 2024 20:28:03 +0000
Message-ID: <346509.patch.6a8726184096@nixpkgs.nixlore.dev>
In-Reply-To: <346509@nixpkgs.nixlore.dev>
References: <346509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346509/commits/6a87261840965b5be18e9b1e0736a11dea3f6dff
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ploomber/jupysql-plugin/blob/0.4.5/CHANGELOG.md
---
 pkgs/development/python-modules/jupysql-plugin/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jupysql-plugin/default.nix b/pkgs/development/python-modules/jupysql-plugin/default.nix
index 40ddfaab803f..c541ef4b3570 100644
--- a/pkgs/development/python-modules/jupysql-plugin/default.nix
+++ b/pkgs/development/python-modules/jupysql-plugin/default.nix
@@ -12,16 +12,16 @@
 
 buildPythonPackage rec {
   pname = "jupysql-plugin";
-  version = "0.4.4";
+  version = "0.4.5";
 
   pyproject = true;
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.7";
 
   # using pypi archive which includes pre-built assets
   src = fetchPypi {
     pname = "jupysql_plugin";
     inherit version;
-    hash = "sha256-kuaKknbc00nLGwCUsULgUFT52yoptUH2mnUyGYbYYKk=";
+    hash = "sha256-cIXheImO4BL00zn101ZDIzKl2qkIDsTNswZOCs54lNY=";
   };
 
   build-system = [
