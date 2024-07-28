From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kaggle: 1.6.14 -> 1.6.17
Date: Sun, 28 Jul 2024 05:08:31 +0000
Message-ID: <330580.patch.027037fd7247@nixpkgs.nixlore.dev>
In-Reply-To: <330580@nixpkgs.nixlore.dev>
References: <330580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330580/commits/027037fd724728f7190d83b2265ba3afdbecec03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kaggle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kaggle/default.nix b/pkgs/development/python-modules/kaggle/default.nix
index f20a03e6df3c..474ed30dca59 100644
--- a/pkgs/development/python-modules/kaggle/default.nix
+++ b/pkgs/development/python-modules/kaggle/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "kaggle";
-  version = "1.6.14";
+  version = "1.6.17";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-WDUyveyjyeDK/EkxESxnN7Xmjxh6tZ7nff/fCf3529k=";
+    hash = "sha256-Q5p96h1QOfMg/WrV7CG2iNz6cNQFy0IJW4H0HtxAG4E=";
   };
 
   propagatedBuildInputs = [
