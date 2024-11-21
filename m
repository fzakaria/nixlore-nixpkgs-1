From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pytouchlinesl: 0.1.8 -> 0.2.0
Date: Thu, 21 Nov 2024 07:26:14 +0000
Message-ID: <357785.patch.3ee6aa3e8913@nixpkgs.nixlore.dev>
In-Reply-To: <357785@nixpkgs.nixlore.dev>
References: <357785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357785/commits/3ee6aa3e8913c9a77b3c2f382eed519e6e5af46c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jnsgruk/pytouchlinesl/compare/refs/tags/0.1.8...0.2.0

Changelog: https://github.com/jnsgruk/pytouchlinesl/releases/tag/0.2.0
---
 pkgs/development/python-modules/pytouchlinesl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytouchlinesl/default.nix b/pkgs/development/python-modules/pytouchlinesl/default.nix
index 845b734fc59c..7ff2a0da211a 100644
--- a/pkgs/development/python-modules/pytouchlinesl/default.nix
+++ b/pkgs/development/python-modules/pytouchlinesl/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "pytouchlinesl";
-  version = "0.1.8";
+  version = "0.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "jnsgruk";
     repo = "pytouchlinesl";
     rev = "refs/tags/${version}";
-    hash = "sha256-BSffzy/MKmpPdvk55Ff76i+p4/cY0OHjS/NOc9tEGwo=";
+    hash = "sha256-j/DEzYFopS/wolcycYP70hETT+8Pg/+9vDPYmLcd740=";
   };
 
   build-system = [ setuptools ];
