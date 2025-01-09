From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pymsteams: 0.2.4 -> 0.2.5
Date: Thu, 09 Jan 2025 10:21:11 +0000
Message-ID: <372330.patch.7b40e3c5c9c4@nixpkgs.nixlore.dev>
In-Reply-To: <372330@nixpkgs.nixlore.dev>
References: <372330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372330/commits/7b40e3c5c9c4cc47c245a07ccf60caf21ce223a3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/rveachkc/pymsteams/releases/tag/0.2.5
---
 pkgs/development/python-modules/pymsteams/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pymsteams/default.nix b/pkgs/development/python-modules/pymsteams/default.nix
index 7139081c06cc..12775838665f 100644
--- a/pkgs/development/python-modules/pymsteams/default.nix
+++ b/pkgs/development/python-modules/pymsteams/default.nix
@@ -5,11 +5,12 @@
   pythonOlder,
   requests,
   setuptools,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "pymsteams";
-  version = "0.2.4";
+  version = "0.2.5";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -18,10 +19,13 @@ buildPythonPackage rec {
     owner = "rveachkc";
     repo = "pymsteams";
     tag = version;
-    hash = "sha256-SXFJrhT/5Jf3OVUnVfayNk4BvQ2YFZ6SDTADDQOo3Go=";
+    hash = "sha256-Ze25mcXCRaon6qzWzcltD8kwJTfrG2w5jMswXymmKo4=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   dependencies = [ requests ];
 
