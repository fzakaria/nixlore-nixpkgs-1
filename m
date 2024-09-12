From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.google-cloud-spanner: 3.48.0 -> 3.49.1
Date: Thu, 12 Sep 2024 08:55:06 +0000
Message-ID: <341344.patch.bc12f1ad8f5c@nixpkgs.nixlore.dev>
In-Reply-To: <341344@nixpkgs.nixlore.dev>
References: <341344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341344/commits/bc12f1ad8f5c000ba9894b63290e99b640faab73
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/googleapis/python-spanner/compare/refs/tags/v3.48.0...v3.49.1

Changelog: https://github.com/googleapis/python-spanner/blob/v3.49.1/CHANGELOG.md
---
 .../python-modules/google-cloud-spanner/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-spanner/default.nix b/pkgs/development/python-modules/google-cloud-spanner/default.nix
index 421f2ade417b..14527a19a43a 100644
--- a/pkgs/development/python-modules/google-cloud-spanner/default.nix
+++ b/pkgs/development/python-modules/google-cloud-spanner/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-spanner";
-  version = "3.48.0";
+  version = "3.49.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     owner = "googleapis";
     repo = "python-spanner";
     rev = "refs/tags/v${version}";
-    hash = "sha256-QgLZQ0rgBEmYDAE16K84bSx4bFWJRviY1WqsVwKcO6w=";
+    hash = "sha256-KwANiuzVyqsz+KKTqNPM1WftuoMtUXRI8xbIdAzZF+s=";
   };
 
   build-system = [ setuptools ];
