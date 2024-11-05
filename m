From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.python-tado: 0.17.6 -> 0.17.7
Date: Tue, 05 Nov 2024 12:12:41 +0000
Message-ID: <353809.patch.3a3cd6148e3f@nixpkgs.nixlore.dev>
In-Reply-To: <353809@nixpkgs.nixlore.dev>
References: <353809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353809/commits/3a3cd6148e3fa8e43d3b5452409f4a07ecb4f459
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wmalgadey/PyTado/compare/refs/tags/0.17.6...0.17.7

Changelog: https://github.com/wmalgadey/PyTado/releases/tag/0.17.7
---
 pkgs/development/python-modules/python-tado/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-tado/default.nix b/pkgs/development/python-modules/python-tado/default.nix
index 6fb45f4f7282..f9f4eb6e6684 100644
--- a/pkgs/development/python-modules/python-tado/default.nix
+++ b/pkgs/development/python-modules/python-tado/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "python-tado";
-  version = "0.17.6";
+  version = "0.17.7";
   pyproject = true;
 
   disabled = pythonOlder "3.5";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "wmalgadey";
     repo = "PyTado";
     rev = "refs/tags/${version}";
-    hash = "sha256-KcYxUKQuO7TLS4YPg2mrBjP+DMnvZeJokGzwmeM/CvE=";
+    hash = "sha256-WpGznYNVpis1pM9PRXHnQVev3JW6baUT5J9iPxwd0Uk=";
   };
 
   build-system = [ setuptools ];
