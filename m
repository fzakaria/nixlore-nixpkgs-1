From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.adext: 0.4.6 -> 0.4.7
Date: Wed, 14 May 2025 19:09:14 +0000
Message-ID: <407125.patch.d6bda74f1e24@nixpkgs.nixlore.dev>
In-Reply-To: <407125@nixpkgs.nixlore.dev>
References: <407125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407125/commits/d6bda74f1e24e70f061175b0a172a4e08ed34e1a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ajschmidt8/adext/releases/tag/v0.4.7
---
 pkgs/development/python-modules/adext/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/adext/default.nix b/pkgs/development/python-modules/adext/default.nix
index 3679cebb0d6e..5c9f59c0f536 100644
--- a/pkgs/development/python-modules/adext/default.nix
+++ b/pkgs/development/python-modules/adext/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "adext";
-  version = "0.4.6";
+  version = "0.4.7";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "ajschmidt8";
     repo = "adext";
     tag = "v${version}";
-    hash = "sha256-K2SXZ/YW+/XM+R8F77nWWV+DyZxCc4GYdrMwUnJ5jPg=";
+    hash = "sha256-cZMA8/t24xk5b1At2LQWeDWuRfPcXBCXpl2T70YxZeA=";
   };
 
   build-system = [ setuptools-scm ];
