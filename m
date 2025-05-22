From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.django-localflavor: 4.0 -> 5.0
Date: Thu, 22 May 2025 14:21:43 +0000
Message-ID: <409784.patch.7fa90f0748a9@nixpkgs.nixlore.dev>
In-Reply-To: <409784@nixpkgs.nixlore.dev>
References: <409784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409784/commits/7fa90f0748a9c46334ea6da3eb385704b81e6064
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/django/django-localflavor/blob/5.0/docs/changelog.rst
---
 .../python-modules/django-localflavor/default.nix            | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-localflavor/default.nix b/pkgs/development/python-modules/django-localflavor/default.nix
index 7576c4e83eef..f93766058764 100644
--- a/pkgs/development/python-modules/django-localflavor/default.nix
+++ b/pkgs/development/python-modules/django-localflavor/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "django-localflavor";
-  version = "4.0";
+  version = "5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django";
     repo = "django-localflavor";
     tag = version;
-    hash = "sha256-UWp3ei1VlEsEfjbJIE+MpffSzYF4X1HEQw+z+5kZoP0=";
+    hash = "sha256-eYhkWfxoZlnxhCIaqBhoEt0+SbkZKkUNUAy4p3tYf4A=";
   };
 
   build-system = [ setuptools ];
@@ -53,6 +53,7 @@ buildPythonPackage rec {
   env.DJANGO_SETTINGS_MODULE = "tests.settings";
 
   meta = with lib; {
+    changelog = "https://github.com/django/django-localflavor/blob/${src.tag}/docs/changelog.rst";
     description = "Country-specific Django helpers";
     homepage = "https://github.com/django/django-localflavor";
     license = licenses.bsd3;
