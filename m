From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.botocore: 1.35.30 -> 1.36.11
Date: Sat, 01 Feb 2025 11:22:44 +0000
Message-ID: <378522.patch.c4fc70c4551d@nixpkgs.nixlore.dev>
In-Reply-To: <378522@nixpkgs.nixlore.dev>
References: <378522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378522/commits/c4fc70c4551d69542a9f357667ceb222f187b5d4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/boto/botocore/blob/1.36.11/CHANGELOG.rst
---
 pkgs/development/python-modules/botocore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/botocore/default.nix b/pkgs/development/python-modules/botocore/default.nix
index 501ca538b4e8..f17643fb7c3f 100644
--- a/pkgs/development/python-modules/botocore/default.nix
+++ b/pkgs/development/python-modules/botocore/default.nix
@@ -19,12 +19,12 @@
 
 buildPythonPackage rec {
   pname = "botocore";
-  version = "1.35.30"; # N.B: if you change this, change boto3 and awscli to a matching version
+  version = "1.36.11"; # N.B: if you change this, change boto3 and awscli to a matching version
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-q1NQ6KUOSNNx+i1RfWXCmkDEN4jLmhU4f5PqxaI98P0=";
+    hash = "sha256-yRm+iD+VueDDAhQpo2XUDNeUS4NFoHrzDcjYkc7v4Ho=";
   };
 
   pythonRelaxDeps = [ "urllib3" ];
