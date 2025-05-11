From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_python312Packages.morecantile:_6.1.0_=E2=86=92_6.2.?= =?utf-8?q?0?=
Date: Sun, 11 May 2025 12:54:10 +0000
Message-ID: <406163.patch.c804ff5f1ca6@nixpkgs.nixlore.dev>
In-Reply-To: <406163@nixpkgs.nixlore.dev>
References: <406163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406163/commits/c804ff5f1ca64d86e17724b8de02289d88c4a7a3
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/morecantile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/morecantile/default.nix b/pkgs/development/python-modules/morecantile/default.nix
index 7d5bc5801c87..c5e29eecfd02 100644
--- a/pkgs/development/python-modules/morecantile/default.nix
+++ b/pkgs/development/python-modules/morecantile/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "morecantile";
-  version = "6.1.0";
+  version = "6.2.0";
   pyproject = true;
   disabled = pythonOlder "3.8";
 
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "developmentseed";
     repo = "morecantile";
     tag = version;
-    hash = "sha256-+gfmXbse3fnLepZQBwuC8KTNmJs7Lb69jvV89Bv9DF8=";
+    hash = "sha256-ohTSgkjgaANS/Pli4fao+THA4ltts6svj5CdJEgorz0=";
   };
 
   nativeBuildInputs = [ flit ];
