From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.language-data: 1.2.0 -> 1.3.0
Date: Tue, 19 Nov 2024 18:45:37 +0000
Message-ID: <357357.patch.dffdc71078d2@nixpkgs.nixlore.dev>
In-Reply-To: <357357@nixpkgs.nixlore.dev>
References: <357357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357357/commits/dffdc71078d244f22f33b8849e73bc28b94b5c1e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/language-data/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/language-data/default.nix b/pkgs/development/python-modules/language-data/default.nix
index da1a35456152..4c6f19d2ea88 100644
--- a/pkgs/development/python-modules/language-data/default.nix
+++ b/pkgs/development/python-modules/language-data/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "language-data";
-  version = "1.2.0";
+  version = "1.3.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "georgkrause";
     repo = "language_data";
     rev = "refs/tags/v${version}";
-    hash = "sha256-TVWyDEDI6NBioc8DqhXzpLS22EFKsZ/nan2vfgFsieQ=";
+    hash = "sha256-qHPie07GtVPKP/PFlP72XVVrl6j+5A8fIO729aPRsrc=";
   };
 
   build-system = [ setuptools-scm ];
