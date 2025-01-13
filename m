From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.levenshtein: 0.26.0 -> 0.26.1
Date: Mon, 13 Jan 2025 10:08:17 +0000
Message-ID: <373405.patch.363d0713f63f@nixpkgs.nixlore.dev>
In-Reply-To: <373405@nixpkgs.nixlore.dev>
References: <373405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373405/commits/363d0713f63fbb026111b488834ee5a68d5596ed
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/maxbachmann/Levenshtein/compare/refs/tags/v0.26.0...v0.26.1

Changelog: https://github.com/maxbachmann/Levenshtein/blob/refs/tags/v0.26.1/HISTORY.md
---
 pkgs/development/python-modules/levenshtein/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/levenshtein/default.nix b/pkgs/development/python-modules/levenshtein/default.nix
index 367c6f0eb1ec..839d413a37b3 100644
--- a/pkgs/development/python-modules/levenshtein/default.nix
+++ b/pkgs/development/python-modules/levenshtein/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "levenshtein";
-  version = "0.26.0";
+  version = "0.26.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "maxbachmann";
     repo = "Levenshtein";
     tag = "v${version}";
-    hash = "sha256-uLOOAmJ8Y0z+tuIIOSnI8qZoZ+IA2+tNBX1lDCvc8+A=";
+    hash = "sha256-bK7zK/SSwYUIdBhfUN9fZ/uIVALjkozPEKPOia0Yoic=";
     fetchSubmodules = true; # # for vendored `rapidfuzz-cpp`
   };
 
