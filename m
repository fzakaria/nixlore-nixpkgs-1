From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.geodatasets: 2024.7.0 -> 2024.8.0
Date: Sat, 31 Aug 2024 05:11:30 +0000
Message-ID: <338546.patch.b1782d07c711@nixpkgs.nixlore.dev>
In-Reply-To: <338546@nixpkgs.nixlore.dev>
References: <338546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338546/commits/b1782d07c711a92f6862c4386c367401ae27e249
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geodatasets/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/geodatasets/default.nix b/pkgs/development/python-modules/geodatasets/default.nix
index e61305cd0371..d056d10fe057 100644
--- a/pkgs/development/python-modules/geodatasets/default.nix
+++ b/pkgs/development/python-modules/geodatasets/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "geodatasets";
-  version = "2024.7.0";
+  version = "2024.8.0";
   pyproject = true;
   disabled = pythonOlder "3.8";
 
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "geopandas";
     repo = "geodatasets";
     rev = "refs/tags/${version}";
-    hash = "sha256-DNM3DUtj+hfwiqjnCf3OSiSuuf1AbFnyCN9KPDBisyU=";
+    hash = "sha256-GJ7RyFlohlRz0RbQ80EewZUmIX9CJkSfUMY/uMNTtEM=";
   };
 
   build-system = [ setuptools-scm ];
