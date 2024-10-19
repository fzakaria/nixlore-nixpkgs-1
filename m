From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.types-html5lib: 1.1.11.20240806 -> 1.1.11.20241018
Date: Sat, 19 Oct 2024 19:17:59 +0000
Message-ID: <349845.patch.75ed9ddb97c4@nixpkgs.nixlore.dev>
In-Reply-To: <349845@nixpkgs.nixlore.dev>
References: <349845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349845/commits/75ed9ddb97c486cc4d3bc6d6c6b36a543dc8fd8f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-html5lib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-html5lib/default.nix b/pkgs/development/python-modules/types-html5lib/default.nix
index 2bd3c889d8f7..e7916e63218c 100644
--- a/pkgs/development/python-modules/types-html5lib/default.nix
+++ b/pkgs/development/python-modules/types-html5lib/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "types-html5lib";
-  version = "1.1.11.20240806";
+  version = "1.1.11.20241018";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-gGDcmLr2PWeWp2W7vICf/596OD9uOprdUm+BTAhlRe8=";
+    hash = "sha256-mAQlVf942eOlHHfJGLEEGsu362xAVAjYqeFQ/1vsyvo=";
   };
 
   nativeBuildInputs = [ setuptools ];
