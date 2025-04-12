From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-csp: 3.8 -> 4.0
Date: Sat, 12 Apr 2025 07:54:47 +0000
Message-ID: <398080.patch.72834343ef48@nixpkgs.nixlore.dev>
In-Reply-To: <398080@nixpkgs.nixlore.dev>
References: <398080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398080/commits/72834343ef48cf3b36a402e4898b700bb0274589
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-csp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-csp/default.nix b/pkgs/development/python-modules/django-csp/default.nix
index 5c5920404fbc..70ec6444eee8 100644
--- a/pkgs/development/python-modules/django-csp/default.nix
+++ b/pkgs/development/python-modules/django-csp/default.nix
@@ -17,13 +17,13 @@
 
 buildPythonPackage rec {
   pname = "django-csp";
-  version = "3.8";
+  version = "4.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "django_csp";
-    hash = "sha256-7w8an32Nporm4WnALprGYcDs8E23Dg0dhWQFEqaEccA=";
+    hash = "sha256-snAQu3Ausgo9rTKReN8rYaK4LTOLcPvcE8OjvShxKDM=";
   };
 
   postPatch = ''
