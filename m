From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] python3Packages.scrapy: 2.11.2 -> 2.12.0
Date: Wed, 22 Jan 2025 11:44:02 +0000
Message-ID: <375797.patch.acb03f3e49b0@nixpkgs.nixlore.dev>
In-Reply-To: <375797@nixpkgs.nixlore.dev>
References: <375797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375797/commits/acb03f3e49b05c3d9ce522dce79e468c652b7005
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/scrapy/scrapy/raw/2.12.0/docs/news.rst
---
 pkgs/development/python-modules/scrapy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/scrapy/default.nix b/pkgs/development/python-modules/scrapy/default.nix
index 72d80fe80c23..969ff63ac7b6 100644
--- a/pkgs/development/python-modules/scrapy/default.nix
+++ b/pkgs/development/python-modules/scrapy/default.nix
@@ -36,7 +36,7 @@
 
 buildPythonPackage rec {
   pname = "scrapy";
-  version = "2.11.2";
+  version = "2.12.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -45,7 +45,7 @@ buildPythonPackage rec {
     owner = "scrapy";
     repo = "scrapy";
     tag = version;
-    hash = "sha256-EaO1kQ3VSTwEW+r0kSKycOxHNTPwwCVjch1ZBrTU0qQ=";
+    hash = "sha256-o3+57+bZRohgrld2EuoQDU2LioJu0jmaC/RPREvI1t8=";
   };
 
   pythonRelaxDeps = [
@@ -148,7 +148,7 @@ buildPythonPackage rec {
       range of purposes, from data mining to monitoring and automated testing.
     '';
     homepage = "https://scrapy.org/";
-    changelog = "https://github.com/scrapy/scrapy/raw/${version}/docs/news.rst";
+    changelog = "https://github.com/scrapy/scrapy/raw/${src.tag}/docs/news.rst";
     license = licenses.bsd3;
     maintainers = with maintainers; [ vinnymeller ];
   };
