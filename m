From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dvc: 3.60.1 -> 3.61.0
Date: Mon, 07 Jul 2025 19:53:09 +0000
Message-ID: <423303.patch.7fc227e51f61@nixpkgs.nixlore.dev>
In-Reply-To: <423303@nixpkgs.nixlore.dev>
References: <423303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423303/commits/7fc227e51f61e213b090a334e1143bf49a42906c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iterative/dvc/compare/refs/tags/3.60.1...refs/tags/3.61.0

Changelog: https://github.com/iterative/dvc/releases/tag/3.61.0
---
 pkgs/development/python-modules/dvc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dvc/default.nix b/pkgs/development/python-modules/dvc/default.nix
index 564efefd6e00..8df7e8f5ee98 100644
--- a/pkgs/development/python-modules/dvc/default.nix
+++ b/pkgs/development/python-modules/dvc/default.nix
@@ -65,7 +65,7 @@
 
 buildPythonPackage rec {
   pname = "dvc";
-  version = "3.60.1";
+  version = "3.61.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -74,7 +74,7 @@ buildPythonPackage rec {
     owner = "iterative";
     repo = "dvc";
     tag = version;
-    hash = "sha256-e5QOWpx0Q47BJxnw9zWi483uezDN1pRevuBCrFGNpp0=";
+    hash = "sha256-M7McpKDiTHAMM8FY/TFLVqSAhQsgHH2am6yWZa3cSR4=";
   };
 
   pythonRelaxDeps = [
