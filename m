From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python312Packages.pyjwt: 2.9.0 -> 2.10.1
Date: Tue, 03 Dec 2024 20:36:16 +0000
Message-ID: <361548.patch.4a9cb54aab87@nixpkgs.nixlore.dev>
In-Reply-To: <361548@nixpkgs.nixlore.dev>
References: <361548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361548/commits/4a9cb54aab87faec422a096148b5cf25ca0217c6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jpadilla/pyjwt/blob/2.10.1/CHANGELOG.rst
---
 pkgs/development/python-modules/pyjwt/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyjwt/default.nix b/pkgs/development/python-modules/pyjwt/default.nix
index daffbcb6d70c..7488891a717e 100644
--- a/pkgs/development/python-modules/pyjwt/default.nix
+++ b/pkgs/development/python-modules/pyjwt/default.nix
@@ -5,7 +5,6 @@
   setuptools,
   cryptography,
   pytestCheckHook,
-  pythonOlder,
   sphinxHook,
   sphinx-rtd-theme,
   zope-interface,
@@ -14,16 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pyjwt";
-  version = "2.9.0";
+  version = "2.10.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "jpadilla";
     repo = "pyjwt";
     rev = "refs/tags/${version}";
-    hash = "sha256-z1sqaSeign0ZDFcg94cli0fIVBxcK14VUlgP+mSaxRA=";
+    hash = "sha256-BPVythRLpglYtpLEoaC7+Q4l9izYXH2M9JEbxdyQZqU=";
   };
 
   outputs = [
