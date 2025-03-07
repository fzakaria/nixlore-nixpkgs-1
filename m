From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.nemosis: 3.8.0 -> 3.8.1
Date: Fri, 07 Mar 2025 18:13:46 +0000
Message-ID: <387973.patch.ed09b84f1d4c@nixpkgs.nixlore.dev>
In-Reply-To: <387973@nixpkgs.nixlore.dev>
References: <387973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387973/commits/ed09b84f1d4cb197e790f4c42cc1d2cf2650dc38
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nemosis/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/nemosis/default.nix b/pkgs/development/python-modules/nemosis/default.nix
index 57fe4ebd1d93..9bd6ee6977cd 100644
--- a/pkgs/development/python-modules/nemosis/default.nix
+++ b/pkgs/development/python-modules/nemosis/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
+  hatchling,
   requests,
   beautifulsoup4,
   feather-format,
@@ -15,17 +15,17 @@
 
 buildPythonPackage rec {
   pname = "nemosis";
-  version = "3.8.0";
+  version = "3.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "UNSW-CEEM";
     repo = "NEMOSIS";
     tag = "v${version}";
-    hash = "sha256-vvDASzZvcDx36PnfbAvBi4mlIjBQJFVWv43V2LzGd9g=";
+    hash = "sha256-4Bb9yZUfwkFQVNSVGtg3APXPovos23oHAx4v+6aa7MM=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
   dependencies = [
     beautifulsoup4
     feather-format
