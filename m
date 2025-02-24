From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.adext: 0.4.3 -> 0.4.4
Date: Mon, 24 Feb 2025 23:02:50 +0000
Message-ID: <384886.patch.cc6b67e60d8f@nixpkgs.nixlore.dev>
In-Reply-To: <384886@nixpkgs.nixlore.dev>
References: <384886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384886/commits/cc6b67e60d8f9dd5d92c3fcc820611f7c7b58ae7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ajschmidt8/adext/compare/refs/tags/v0.4.3...v0.4.4

Changelog: https://github.com/ajschmidt8/adext/releases/tag/v0.4.4
---
 pkgs/development/python-modules/adext/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/adext/default.nix b/pkgs/development/python-modules/adext/default.nix
index 6b9326076b07..266e5ca63b4b 100644
--- a/pkgs/development/python-modules/adext/default.nix
+++ b/pkgs/development/python-modules/adext/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "adext";
-  version = "0.4.3";
+  version = "0.4.4";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "ajschmidt8";
     repo = "adext";
     tag = "v${version}";
-    hash = "sha256-y8BvcSc3vD0FEWiyzW2Oh6PBS2Itjs2sz+9Dzh5yqSg=";
+    hash = "sha256-KzL9yNdWgeO4Q5NzyHgxWv5gy2Awr86qYD526dyZCtM=";
   };
 
   build-system = [ setuptools-scm ];
