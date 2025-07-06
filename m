From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.gios: 6.0.0 -> 6.1.0
Date: Sun, 06 Jul 2025 23:40:48 +0000
Message-ID: <423053.patch.c8dc288b7037@nixpkgs.nixlore.dev>
In-Reply-To: <423053@nixpkgs.nixlore.dev>
References: <423053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423053/commits/c8dc288b70376c5a6e35d27e59a84f7c824c5267
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bieniu/gios/compare/refs/tags/6.0.0...refs/tags/6.1.0

Changelog: https://github.com/bieniu/gios/releases/tag/6.1.0
---
 pkgs/development/python-modules/gios/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gios/default.nix b/pkgs/development/python-modules/gios/default.nix
index 9272dcd18b06..5e77d7c05454 100644
--- a/pkgs/development/python-modules/gios/default.nix
+++ b/pkgs/development/python-modules/gios/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "gios";
-  version = "6.0.0";
+  version = "6.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "bieniu";
     repo = "gios";
     tag = version;
-    hash = "sha256-SCVyEHxTV+6+3mLh8HEutRXHV2Xt0JzOrNnIKtIcFXw=";
+    hash = "sha256-l7yT0MTYsoI/+q4zZeLpAfvosfKwYIYo1NWmRA6wR4o=";
   };
 
   build-system = [ setuptools ];
