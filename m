From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] python311Packages.pynetdicom: test with pytest 7
Date: Tue, 26 Mar 2024 15:32:38 +0000
Message-ID: <299223.patch.500ab0f10200@nixpkgs.nixlore.dev>
In-Reply-To: <299223@nixpkgs.nixlore.dev>
References: <299223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299223/commits/500ab0f102001d628ac575c840534aa9017a201e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynetdicom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynetdicom/default.nix b/pkgs/development/python-modules/pynetdicom/default.nix
index 4a78f020f3b7..65fcd8f98b7a 100644
--- a/pkgs/development/python-modules/pynetdicom/default.nix
+++ b/pkgs/development/python-modules/pynetdicom/default.nix
@@ -5,7 +5,7 @@
 , fetchpatch
 , pydicom
 , pyfakefs
-, pytestCheckHook
+, pytest7CheckHook
 , sqlalchemy
 , pythonOlder
 }:
@@ -38,7 +38,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pyfakefs
-    pytestCheckHook
+    pytest7CheckHook
     sqlalchemy
   ];
 
