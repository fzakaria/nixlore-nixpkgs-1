From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.jupysql: 0.10.13 -> 0.10.14
Date: Fri, 04 Oct 2024 20:28:04 +0000
Message-ID: <346509.patch.08739d209dd0@nixpkgs.nixlore.dev>
In-Reply-To: <346509@nixpkgs.nixlore.dev>
References: <346509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346509/commits/08739d209dd02203c66e3e8cbcb56a42abff4908
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ploomber/jupysql/compare/refs/tags/0.10.13...0.10.14

Changelog: https://github.com/ploomber/jupysql/blob/0.10.14/CHANGELOG.md
---
 pkgs/development/python-modules/jupysql/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/jupysql/default.nix b/pkgs/development/python-modules/jupysql/default.nix
index ec9f51237679..6e5c9a8c1492 100644
--- a/pkgs/development/python-modules/jupysql/default.nix
+++ b/pkgs/development/python-modules/jupysql/default.nix
@@ -37,7 +37,7 @@
 
 buildPythonPackage rec {
   pname = "jupysql";
-  version = "0.10.13";
+  version = "0.10.14";
 
   pyproject = true;
 
@@ -45,11 +45,9 @@ buildPythonPackage rec {
     owner = "ploomber";
     repo = "jupysql";
     rev = "refs/tags/${version}";
-    hash = "sha256-vNuMGHFkatJS5KjxaOBwZ7JolIDAdYqGq3JNKSV2fKE=";
+    hash = "sha256-UqbAFrpFHYaEvPRoFfxZwWucgUhls8EB0o3vDjnGG7s=";
   };
 
-  pythonRelaxDeps = [ "sqlalchemy" ];
-
   build-system = [ setuptools ];
 
   dependencies = [
@@ -92,9 +90,6 @@ buildPythonPackage rec {
     # require docker
     "src/tests/integration"
 
-    # require network access
-    "src/tests/test_telemetry.py"
-
     # want to download test data from the network
     "src/tests/test_parse.py"
     "src/tests/test_ggplot.py"
