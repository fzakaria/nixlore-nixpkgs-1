From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-app-helper: 3.3.4 -> 3.3.5
Date: Sat, 07 Jun 2025 10:54:55 +0000
Message-ID: <414719.patch.d5c4ea47a00f@nixpkgs.nixlore.dev>
In-Reply-To: <414719@nixpkgs.nixlore.dev>
References: <414719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414719/commits/d5c4ea47a00f3253d7ad9a022ea20da58caf0464
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-app-helper/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-app-helper/default.nix b/pkgs/development/python-modules/django-app-helper/default.nix
index df44fd504147..e9eec971a51b 100644
--- a/pkgs/development/python-modules/django-app-helper/default.nix
+++ b/pkgs/development/python-modules/django-app-helper/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "django-app-helper";
-  version = "3.3.4";
+  version = "3.3.5";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "nephila";
     repo = "django-app-helper";
     tag = version;
-    hash = "sha256-4nFg8B1uxGJVY1jcGr0e2Oi14lqXcFOi0HJ+ogE2ikg=";
+    hash = "sha256-gnTEzmQ4h4FWc2+s68VW/yVAkKFdj4U2VMkJKTAnQOM=";
   };
 
   build-system = [ setuptools ];
@@ -56,7 +56,7 @@ buildPythonPackage rec {
   meta = {
     description = "Helper for Django applications development";
     homepage = "https://django-app-helper.readthedocs.io";
-    changelog = "https://github.com/nephila/django-app-helper/releases/tag/${version}";
+    changelog = "https://github.com/nephila/django-app-helper/releases/tag/${src.tag}";
     license = lib.licenses.gpl2Only;
     maintainers = [ lib.maintainers.onny ];
   };
