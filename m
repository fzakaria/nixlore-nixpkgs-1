From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python312Packages.validators: 0.24.0 -> 0.28.0
Date: Mon, 25 Mar 2024 09:32:39 +0000
Message-ID: <298880.patch.c2369fc716f6@nixpkgs.nixlore.dev>
In-Reply-To: <298880@nixpkgs.nixlore.dev>
References: <298880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298880/commits/c2369fc716f62f8bb16eb5c705868651a2e962b4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-validators/validators/compare/refs/tags/0.24.0...0.28.0

Changelog: https://github.com/python-validators/validators/blob/0.28.0/CHANGES.md
---
 pkgs/development/python-modules/validators/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/validators/default.nix b/pkgs/development/python-modules/validators/default.nix
index 68c846a906d8..4a5e2f7df1cf 100644
--- a/pkgs/development/python-modules/validators/default.nix
+++ b/pkgs/development/python-modules/validators/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "validators";
-  version = "0.24.0";
+  version = "0.28.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "python-validators";
     repo = "validators";
     rev = "refs/tags/${version}";
-    hash = "sha256-zwjWv7zUkn+GCLRuW7BxQDRq6ri4Qi+J1c4hr7xC4vA=";
+    hash = "sha256-r3SQvt96y8e9odWxz0GjVKH3+Pa0Lqs+tbhryeGaZUU=";
   };
 
   build-system = [ setuptools ];
