From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cssbeautifier: 1.15.2 -> 1.15.4
Date: Sun, 09 Mar 2025 03:29:32 +0000
Message-ID: <388356.patch.2bdf0d8f0d97@nixpkgs.nixlore.dev>
In-Reply-To: <388356@nixpkgs.nixlore.dev>
References: <388356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388356/commits/2bdf0d8f0d97c79386428c544adf07c8da1e8f0d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cssbeautifier/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cssbeautifier/default.nix b/pkgs/development/python-modules/cssbeautifier/default.nix
index bd815a80ea9c..b5895251e8ec 100644
--- a/pkgs/development/python-modules/cssbeautifier/default.nix
+++ b/pkgs/development/python-modules/cssbeautifier/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "cssbeautifier";
-  version = "1.15.2";
+  version = "1.15.4";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-AtQv+mrvqofxhFK0N9u3P2uY9C6ahHWYENxY96a/wmw=";
+    hash = "sha256-m7CNw/ZMEBoBZ38Sis8BkFkUz0Brr4dDTc3gW3TArPU=";
   };
 
   nativeBuildInputs = [ setuptools ];
