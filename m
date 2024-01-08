From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.pymeteoclimatic: 0.0.6 -> 0.1.0
Date: Mon, 08 Jan 2024 21:45:30 +0000
Message-ID: <279692.patch.6ed7e90a0616@nixpkgs.nixlore.dev>
In-Reply-To: <279692@nixpkgs.nixlore.dev>
References: <279692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279692/commits/6ed7e90a0616b57a22c88cdd2c4137db2b96be46
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/adrianmo/pymeteoclimatic/compare/0.0.6...0.1.0
---
 pkgs/development/python-modules/pymeteoclimatic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymeteoclimatic/default.nix b/pkgs/development/python-modules/pymeteoclimatic/default.nix
index b47809d13a77..9f4768c055d6 100644
--- a/pkgs/development/python-modules/pymeteoclimatic/default.nix
+++ b/pkgs/development/python-modules/pymeteoclimatic/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "pymeteoclimatic";
-  version = "0.0.6";
+  version = "0.1.0";
   format = "setuptools";
   disabled = pythonOlder "3.6";
 
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "adrianmo";
     repo = pname;
     rev = version;
-    sha256 = "0ys0d6jy7416gbsd0pqgvm5ygzn36pjdaklqi4q56vsb13zn7y0h";
+    sha256 = "sha256-rP0+OYDnQ4GuoV7DzR6jtgH6ilTMLjdaEFJcz3L0GYQ=";
   };
 
   propagatedBuildInputs = [
