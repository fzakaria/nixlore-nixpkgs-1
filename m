From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cssbeautifier: 1.15.1 -> 1.15.2
Date: Sun, 09 Feb 2025 23:52:10 +0000
Message-ID: <380762.patch.2f76c052df6d@nixpkgs.nixlore.dev>
In-Reply-To: <380762@nixpkgs.nixlore.dev>
References: <380762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380762/commits/2f76c052df6da107623dae1f8c037eb0df4eaa9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cssbeautifier/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cssbeautifier/default.nix b/pkgs/development/python-modules/cssbeautifier/default.nix
index ebb76a8346d3..bd815a80ea9c 100644
--- a/pkgs/development/python-modules/cssbeautifier/default.nix
+++ b/pkgs/development/python-modules/cssbeautifier/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "cssbeautifier";
-  version = "1.15.1";
+  version = "1.15.2";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-n3BkNirt1VnFXu7Pa2vtZeBfM0iNy+OQRPBAPCbhwAY=";
+    hash = "sha256-AtQv+mrvqofxhFK0N9u3P2uY9C6ahHWYENxY96a/wmw=";
   };
 
   nativeBuildInputs = [ setuptools ];
