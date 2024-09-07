From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pysmi: 1.4.4 -> 1.5.0
Date: Sat, 07 Sep 2024 16:46:49 +0000
Message-ID: <340338.patch.3bfca496c5bc@nixpkgs.nixlore.dev>
In-Reply-To: <340338@nixpkgs.nixlore.dev>
References: <340338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340338/commits/3bfca496c5bc7fb904263cc65165d30e7844cb7b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lextudio/pysmi/compare/refs/tags/v1.4.4...1.5.0

Changelog: https://github.com/lextudio/pysmi/blob/v1.5.0/CHANGES.rst
---
 pkgs/development/python-modules/pysmi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysmi/default.nix b/pkgs/development/python-modules/pysmi/default.nix
index b7d67be5274b..4d516cf6458d 100644
--- a/pkgs/development/python-modules/pysmi/default.nix
+++ b/pkgs/development/python-modules/pysmi/default.nix
@@ -18,7 +18,7 @@
 }:
 
 buildPythonPackage rec {
-  version = "1.4.4";
+  version = "1.5.0";
   pname = "pysmi";
   pyproject = true;
 
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "lextudio";
     repo = "pysmi";
     rev = "refs/tags/v${version}";
-    hash = "sha256-9ArKo1UT4g+H8Z51NZ6rHlOhyz2grAc1V8Xl+ztfYic=";
+    hash = "sha256-9yAsseMI50RhVeyFvuTo/pN9ftrvvUWYCacy2v3VVT8=";
   };
 
   build-system = [ poetry-core ];
