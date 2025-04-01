From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.django-allauth: 65.5.0 -> 65.6.0
Date: Tue, 01 Apr 2025 21:01:53 +0000
Message-ID: <395292.patch.0867a9b91d7b@nixpkgs.nixlore.dev>
In-Reply-To: <395292@nixpkgs.nixlore.dev>
References: <395292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395292/commits/0867a9b91d7b24132d34810c8e8549a850928ee9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pennersr/django-allauth/compare/refs/tags/65.5.0...65.6.0

Changelog: https://github.com/pennersr/django-allauth/blob/65.6.0/ChangeLog.rst
---
 pkgs/development/python-modules/django-allauth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-allauth/default.nix b/pkgs/development/python-modules/django-allauth/default.nix
index a8151e8645f1..504ed1cb9136 100644
--- a/pkgs/development/python-modules/django-allauth/default.nix
+++ b/pkgs/development/python-modules/django-allauth/default.nix
@@ -40,7 +40,7 @@
 
 buildPythonPackage rec {
   pname = "django-allauth";
-  version = "65.5.0";
+  version = "65.6.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -49,7 +49,7 @@ buildPythonPackage rec {
     owner = "pennersr";
     repo = "django-allauth";
     tag = version;
-    hash = "sha256-VHMt3iX8q+tgXQ86xDhGOmlQLvmBZJN5N3w+C96J8cA=";
+    hash = "sha256-4ilsaGkfkwKvbaQylvZAelapkH4PZe+/uPh4WgbInlE=";
   };
 
   nativeBuildInputs = [ gettext ];
