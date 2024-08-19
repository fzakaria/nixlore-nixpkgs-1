From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.simplejson: 3.19.2 -> 3.19.3
Date: Mon, 19 Aug 2024 20:38:20 +0000
Message-ID: <335910.patch.d8f8be9ddab1@nixpkgs.nixlore.dev>
In-Reply-To: <335910@nixpkgs.nixlore.dev>
References: <335910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335910/commits/d8f8be9ddab15607bb8e9adab1109a5a96f1e0e8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/simplejson/simplejson/compare/refs/tags/v3.19.2...v3.19.3

Changelog: https://github.com/simplejson/simplejson/blob/v3.19.3/CHANGES.txt
---
 pkgs/development/python-modules/simplejson/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/simplejson/default.nix b/pkgs/development/python-modules/simplejson/default.nix
index bbebbfd35867..715e6fccab2d 100644
--- a/pkgs/development/python-modules/simplejson/default.nix
+++ b/pkgs/development/python-modules/simplejson/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "simplejson";
-  version = "3.19.2";
+  version = "3.19.3";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = pname;
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-+HHtU6sxxwISciLxiwa5m1zj7h/SLDmRxOZNqW5FQSY=";
+    hash = "sha256-M6ohYhw7xvZiNVm9uhotvPHeVsBOwYjDpj2sfXAzf0U=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
