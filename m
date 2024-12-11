From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dicom2nifti: 2.4.11 -> 2.5.1
Date: Wed, 11 Dec 2024 05:17:47 +0000
Message-ID: <364121.patch.b0f93f74f6c2@nixpkgs.nixlore.dev>
In-Reply-To: <364121@nixpkgs.nixlore.dev>
References: <364121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364121/commits/b0f93f74f6c23702c6d7737613a0774bd9e1cb0a
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dicom2nifti/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dicom2nifti/default.nix b/pkgs/development/python-modules/dicom2nifti/default.nix
index b3f9e73e1134..6df9a652fb6f 100644
--- a/pkgs/development/python-modules/dicom2nifti/default.nix
+++ b/pkgs/development/python-modules/dicom2nifti/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "dicom2nifti";
-  version = "2.4.11";
+  version = "2.5.1";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "icometrix";
     repo = pname;
     tag = version;
-    hash = "sha256-/JauQZcCQDl1ukcSE3YPbf1SyhVxDNJUlqnFwdlwYQY=";
+    hash = "sha256-lPaBKqYO8B138fCgeKH6vpwGQhN3JCOnDj5PgaYfRPA=";
   };
 
   build-system = [ setuptools ];
