From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.djangorestframework: 3.15.2 -> 3.16.0
Date: Tue, 29 Apr 2025 01:39:14 +0000
Message-ID: <402703.patch.8deb5284980e@nixpkgs.nixlore.dev>
In-Reply-To: <402703@nixpkgs.nixlore.dev>
References: <402703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402703/commits/8deb5284980ebd04d828afa2f29824839189bd42
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/encode/django-rest-framework/releases/tag/3.15.1
---
 .../python-modules/djangorestframework/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/djangorestframework/default.nix b/pkgs/development/python-modules/djangorestframework/default.nix
index 43a5c0779801..294c729d0bf7 100644
--- a/pkgs/development/python-modules/djangorestframework/default.nix
+++ b/pkgs/development/python-modules/djangorestframework/default.nix
@@ -27,7 +27,7 @@
 
 buildPythonPackage rec {
   pname = "djangorestframework";
-  version = "3.15.2";
+  version = "3.16.0";
   pyproject = true;
   disabled = pythonOlder "3.6";
 
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     owner = "encode";
     repo = "django-rest-framework";
     rev = version;
-    hash = "sha256-ne0sk4m11Ha77tNmCsdhj7QVmCkYj5GjLn/dLF4qxU8=";
+    hash = "sha256-LFq8mUx+jAFFnQTfysYs+DSN941p+8h9mDDOp+LO7VU=";
   };
 
   build-system = [ setuptools ];
