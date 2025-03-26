From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.fastjet: 3.4.2.1 -> 3.4.3.1
Date: Wed, 26 Mar 2025 11:49:20 +0000
Message-ID: <393378.patch.65fe48ed3b86@nixpkgs.nixlore.dev>
In-Reply-To: <393378@nixpkgs.nixlore.dev>
References: <393378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393378/commits/65fe48ed3b861508d6aa946c3080d6b89c92d8c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastjet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastjet/default.nix b/pkgs/development/python-modules/fastjet/default.nix
index 54ebfea342a6..73830c7d5339 100644
--- a/pkgs/development/python-modules/fastjet/default.nix
+++ b/pkgs/development/python-modules/fastjet/default.nix
@@ -33,13 +33,13 @@ in
 
 buildPythonPackage rec {
   pname = "fastjet";
-  version = "3.4.2.1";
+  version = "3.4.3.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "fastjet";
     inherit version;
-    hash = "sha256-YlYJWCdwEBiG+koh1X2app1HinvktryisxP/C024g1k=";
+    hash = "sha256-c9LE3axkm3tJt6RfHHIbJZsA/0s2Cl1UqxGKqKvospI=";
   };
 
   # unvendor fastjet/fastjet-contrib
