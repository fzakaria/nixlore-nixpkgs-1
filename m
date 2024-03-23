From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.ondilo: 0.3.0 -> 0.4.0
Date: Sat, 23 Mar 2024 17:06:17 +0000
Message-ID: <298400.patch.424b1f5e5252@nixpkgs.nixlore.dev>
In-Reply-To: <298400@nixpkgs.nixlore.dev>
References: <298400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298400/commits/424b1f5e5252bc3e60e44562c227437ed4aaa54b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JeromeHXP/ondilo/compare/0.3.0...0.4.0
---
 pkgs/development/python-modules/ondilo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ondilo/default.nix b/pkgs/development/python-modules/ondilo/default.nix
index c766e2cb158d..b9058a6a51de 100644
--- a/pkgs/development/python-modules/ondilo/default.nix
+++ b/pkgs/development/python-modules/ondilo/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "ondilo";
-  version = "0.3.0";
+  version = "0.4.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "JeromeHXP";
     repo = pname;
     rev = version;
-    hash = "sha256-MI6K+41I/IVi+GRBdmRIHbljULDFLAwpo3W8tdxCOBM=";
+    hash = "sha256-BieWdPakQts0QxzQzJYlP6a7ieZ40rAyYqhy8zEvU38=";
   };
 
   propagatedBuildInputs = [
