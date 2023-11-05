From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.django_3: 3.2.22 -> 3.2.23
Date: Sun, 05 Nov 2023 07:18:53 +0000
Message-ID: <265596.patch.469536c290e5@nixpkgs.nixlore.dev>
In-Reply-To: <265596@nixpkgs.nixlore.dev>
References: <265596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265596/commits/469536c290e5adbdebc8cac4bd8f2db3c20e0d74
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.djangoproject.com/en/3.2/releases/3.2.23/
https://www.djangoproject.com/weblog/2023/nov/01/security-releases/

Fixes: CVE-2023-46695 (on Windows only)
(cherry picked from commit 2a7f0dd7f0a55c44ac2233c6fb6076a8c8e74df9)
---
 pkgs/development/python-modules/django/3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django/3.nix b/pkgs/development/python-modules/django/3.nix
index 7796c31ebd0e..077ea73bd8b9 100644
--- a/pkgs/development/python-modules/django/3.nix
+++ b/pkgs/development/python-modules/django/3.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "django";
-  version = "3.2.22";
+  version = "3.2.23";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     pname = "Django";
     inherit version;
-    hash = "sha256-g7bWawbkhIB9d4Jj/cf5GG1NwYYvz6ZQeDBEasawYLo=";
+    hash = "sha256-gpaPNkDinvSnc68sKESPX3oI0AHGrAWzLQKu7mUJUIs=";
   };
 
   patches = [
