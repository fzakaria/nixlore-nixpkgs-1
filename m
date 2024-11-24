From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.apollo-fpga: 1.1.0 -> 1.1.1
Date: Sun, 24 Nov 2024 07:41:03 +0000
Message-ID: <358636.patch.fe61d5b377bc@nixpkgs.nixlore.dev>
In-Reply-To: <358636@nixpkgs.nixlore.dev>
References: <358636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358636/commits/fe61d5b377bcd169d9dfe41398e2b2dbedf48ce5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apollo-fpga/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apollo-fpga/default.nix b/pkgs/development/python-modules/apollo-fpga/default.nix
index 44a0a5a144d0..1e2a719f2ea1 100644
--- a/pkgs/development/python-modules/apollo-fpga/default.nix
+++ b/pkgs/development/python-modules/apollo-fpga/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "apollo-fpga";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
   disabled = pythonOlder "3.8";
 
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "greatscottgadgets";
     repo = "apollo";
     rev = "refs/tags/v${version}";
-    hash = "sha256-9BoHGdqjnWkP83zXdjzyoAhYB6n7SJ/zlr8pvqb+9kg=";
+    hash = "sha256-EDI+bRDePEbkxfQKuDgRsJtlAE0jqcIoQHjpgW0jIoY=";
   };
 
   postPatch = ''
