From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.cx-freeze: 8.0.0 -> 8.1.0
Date: Mon, 21 Apr 2025 06:42:34 +0000
Message-ID: <400473.patch.127bd2297376@nixpkgs.nixlore.dev>
In-Reply-To: <400473@nixpkgs.nixlore.dev>
References: <400473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400473/commits/127bd229737612fae210efad1482ceca7e18e52e
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cx-freeze/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cx-freeze/default.nix b/pkgs/development/python-modules/cx-freeze/default.nix
index f6b327721f05..dd07a6f71cba 100644
--- a/pkgs/development/python-modules/cx-freeze/default.nix
+++ b/pkgs/development/python-modules/cx-freeze/default.nix
@@ -18,15 +18,15 @@
 
 buildPythonPackage rec {
   pname = "cx-freeze";
-  version = "8.0.0";
+  version = "8.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
-    pname = "cx_freeze";
+    pname = "cx_Freeze";
     inherit version;
-    hash = "sha256-gOH4e7FS7Q+X98ZDXgI31Eqt6Zl5knxGJ3cTIqJdVQ0=";
+    hash = "sha256-23hXovh4235rFMZrhW0SAggTquebJbAsxzqY+fBfeuA=";
   };
 
   postPatch = ''
