From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python311Packages.django-storages: 1.14 -> 1.14.2
Date: Tue, 05 Mar 2024 09:29:27 +0000
Message-ID: <293466.patch.272c9ded0434@nixpkgs.nixlore.dev>
In-Reply-To: <293466@nixpkgs.nixlore.dev>
References: <293466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293466/commits/272c9ded0434c3646fe97e6cbebe28b02505e0d5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jschneier/django-storages/compare/refs/tags/1.14...1.14.2

Changelog: https://github.com/jschneier/django-storages/blob/1.14.2/CHANGELOG.rst
---
 pkgs/development/python-modules/django-storages/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-storages/default.nix b/pkgs/development/python-modules/django-storages/default.nix
index 9db23751d484..8a9d4f9dcf9c 100644
--- a/pkgs/development/python-modules/django-storages/default.nix
+++ b/pkgs/development/python-modules/django-storages/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "django-storages";
-  version = "1.14";
+  version = "1.14.2";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "jschneier";
     repo = "django-storages";
     rev = "refs/tags/${version}";
-    hash = "sha256-q+vQm1T5/ueGPfwzuUOmSI/nESchqJc4XizJieBsLWc=";
+    hash = "sha256-V0uFZvnBi0B31b/j/u3Co6dd9XcdVefiSkl3XmCTJG4=";
   };
 
   nativeBuildInputs = [
