From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pathable: 0.4.3 -> 0.4.4
Date: Sat, 11 Jan 2025 08:59:51 +0000
Message-ID: <372869.patch.604a29a10fdf@nixpkgs.nixlore.dev>
In-Reply-To: <372869@nixpkgs.nixlore.dev>
References: <372869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372869/commits/604a29a10fdf2dfb694d2ccdc1179831e108ced1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/p1c2u/pathable/compare/refs/tags/0.4.3...0.4.4

Changelog: https://github.com/p1c2u/pathable/releases/tag/0.4.4
---
 pkgs/development/python-modules/pathable/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pathable/default.nix b/pkgs/development/python-modules/pathable/default.nix
index 2cb4b5c6b566..4ec76c85f5fe 100644
--- a/pkgs/development/python-modules/pathable/default.nix
+++ b/pkgs/development/python-modules/pathable/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "pathable";
-  version = "0.4.3";
+  version = "0.4.4";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "p1c2u";
     repo = pname;
     tag = version;
-    hash = "sha256-4QRFjbeaggoEPVGAmSY+qVMNW0DKqarNfRXaH6B58ew=";
+    hash = "sha256-nN5jpI0Zi5ofdSuN9QbTHDXPmQRq9KAn8SoHuNDpZaw=";
   };
 
   nativeBuildInputs = [ poetry-core ];
