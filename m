From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-glanceclient: 4.8.0 -> 4.9.0
Date: Thu, 10 Jul 2025 12:52:31 +0000
Message-ID: <424040.patch.2cea175994e1@nixpkgs.nixlore.dev>
In-Reply-To: <424040@nixpkgs.nixlore.dev>
References: <424040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424040/commits/2cea175994e14452eb876413cdf72aac737033e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-glanceclient/default.nix         | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-glanceclient/default.nix b/pkgs/development/python-modules/python-glanceclient/default.nix
index ae5626100717..dbbb4e8294c8 100644
--- a/pkgs/development/python-modules/python-glanceclient/default.nix
+++ b/pkgs/development/python-modules/python-glanceclient/default.nix
@@ -13,7 +13,6 @@
   oslo-i18n,
   wrapt,
   pyopenssl,
-  pythonOlder,
   stestr,
   testscenarios,
   ddt,
@@ -22,7 +21,7 @@
 }:
 let
   pname = "python-glanceclient";
-  version = "4.8.0";
+  version = "4.9.0";
 
   disabledTests = [
     # Skip tests which require networking.
@@ -49,12 +48,10 @@ buildPythonPackage {
   inherit pname version;
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchPypi {
     pname = "python_glanceclient";
     inherit version;
-    hash = "sha256-+FtvyB8ns02hyHSEswl2WdsFKavRxnWV0vD+fLFZA2w=";
+    hash = "sha256-+PANkCIO8wtLFgV64MfELMKdhHIcBntoVNU50sXdsVQ=";
   };
 
   postPatch = ''
