From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python313Packages.pysigma: 0.11.19 -> 0.11.20
Date: Mon, 19 May 2025 22:43:25 +0000
Message-ID: <408884.patch.dcad51fa7ce3@nixpkgs.nixlore.dev>
In-Reply-To: <408884@nixpkgs.nixlore.dev>
References: <408884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408884/commits/dcad51fa7ce306dc74ca45048d8721ca064c9072
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SigmaHQ/pySigma/compare/refs/tags/v0.11.19...v0.11.20

Changelog: https://github.com/SigmaHQ/pySigma/releases/tag/v0.11.20
(cherry picked from commit beba1d923f8b0dbf630eb9e303ac1890e10f3f8d)
---
 pkgs/development/python-modules/pysigma/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma/default.nix b/pkgs/development/python-modules/pysigma/default.nix
index 0b99073fa5ab..9775104a658d 100644
--- a/pkgs/development/python-modules/pysigma/default.nix
+++ b/pkgs/development/python-modules/pysigma/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "pysigma";
-  version = "0.11.19";
+  version = "0.11.20";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "SigmaHQ";
     repo = "pySigma";
     tag = "v${version}";
-    hash = "sha256-Zji0idW4HkZjbZgbfABJ2W145y19a6no4t4oZUvi0Qs=";
+    hash = "sha256-380o8f5tTKalPce569TJ7xeUR7CahNZ+cIWlKv3yN9w=";
   };
 
   pythonRelaxDeps = [
