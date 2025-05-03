From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-csp: 3.8 -> 4.0
Date: Sat, 03 May 2025 12:48:48 +0000
Message-ID: <403911.patch.a16bb0abbdaf@nixpkgs.nixlore.dev>
In-Reply-To: <403911@nixpkgs.nixlore.dev>
References: <403911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403911/commits/a16bb0abbdaff1f1b4fd265872744af2882923cc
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
