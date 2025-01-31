From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.quixote: 3.6 -> 3.7
Date: Fri, 31 Jan 2025 19:35:50 +0000
Message-ID: <378345.patch.95562703399c@nixpkgs.nixlore.dev>
In-Reply-To: <378345@nixpkgs.nixlore.dev>
References: <378345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378345/commits/95562703399c01672a3a09d197f19e7d166e3e14
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/quixote/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/quixote/default.nix b/pkgs/development/python-modules/quixote/default.nix
index cfbabdb57e44..78eb6b3bf7c4 100644
--- a/pkgs/development/python-modules/quixote/default.nix
+++ b/pkgs/development/python-modules/quixote/default.nix
@@ -9,15 +9,14 @@
 
 buildPythonPackage rec {
   pname = "quixote";
-  version = "3.6";
+  version = "3.7";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
-    pname = "Quixote";
-    inherit version;
-    hash = "sha256-78t6tznI3+vIRkWNi0HDPGhR8aGaET3IMXQvmAPdSSY=";
+    inherit pname version;
+    hash = "sha256-F4u50xz6sNwBIzgEglVnwKTKxguE6f1m9Y2DAUEJsGQ=";
   };
 
   build-system = [ setuptools ];
