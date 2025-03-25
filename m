From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.wagtail: 6.3.2 -> 6.4.1
Date: Tue, 25 Mar 2025 21:06:31 +0000
Message-ID: <393201.patch.ce76df54cf58@nixpkgs.nixlore.dev>
In-Reply-To: <393201@nixpkgs.nixlore.dev>
References: <393201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393201/commits/ce76df54cf5809890e1903e678ba823be7d4f12b
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wagtail/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wagtail/default.nix b/pkgs/development/python-modules/wagtail/default.nix
index 0e6aa006fb15..35a741e95e3f 100644
--- a/pkgs/development/python-modules/wagtail/default.nix
+++ b/pkgs/development/python-modules/wagtail/default.nix
@@ -8,6 +8,7 @@
   django-filter,
   django-modelcluster,
   django-taggit,
+  django-tasks,
   django-treebeard,
   djangorestframework,
   draftjs-exporter,
@@ -26,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "wagtail";
-  version = "6.3.2";
+  version = "6.4.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-5CcSIr0kmAQKYN1eJyKNzUgcwjEKqPyVHw9OI9IPvFA=";
+    hash = "sha256-zsPm1JIKbRePoetvSvgLNw/dVXDtkkuXkQThV/EMoJc=";
   };
 
   postPatch = ''
@@ -49,6 +50,7 @@ buildPythonPackage rec {
     django-filter
     django-modelcluster
     django-taggit
+    django-tasks
     djangorestframework
     draftjs-exporter
     html5lib
