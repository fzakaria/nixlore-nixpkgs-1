From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.scrapy: 2.11.2 -> 2.12.0
Date: Mon, 18 Nov 2024 16:47:57 +0000
Message-ID: <357022.patch.abf6cabd404d@nixpkgs.nixlore.dev>
In-Reply-To: <357022@nixpkgs.nixlore.dev>
References: <357022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357022/commits/abf6cabd404d114ed6d65b13f5e6dc773bd3f054
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scrapy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scrapy/default.nix b/pkgs/development/python-modules/scrapy/default.nix
index 010481da31e8..f587a31f6e7e 100644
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
     rev = "refs/tags/${version}";
-    hash = "sha256-EaO1kQ3VSTwEW+r0kSKycOxHNTPwwCVjch1ZBrTU0qQ=";
+    hash = "sha256-o3+57+bZRohgrld2EuoQDU2LioJu0jmaC/RPREvI1t8=";
   };
 
   pythonRelaxDeps = [
