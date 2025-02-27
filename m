From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-vite: 3.0.6 -> 3.1.0
Date: Thu, 27 Feb 2025 00:08:25 +0000
Message-ID: <385419.patch.e29bf91cb9dc@nixpkgs.nixlore.dev>
In-Reply-To: <385419@nixpkgs.nixlore.dev>
References: <385419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385419/commits/e29bf91cb9dc6f854c7329380e8ad5206014807f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-vite/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-vite/default.nix b/pkgs/development/python-modules/django-vite/default.nix
index 3be5ed7845f3..c25c580fb741 100644
--- a/pkgs/development/python-modules/django-vite/default.nix
+++ b/pkgs/development/python-modules/django-vite/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "django-vite";
-  version = "3.0.6";
+  version = "3.1.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "MrBin99";
     repo = pname;
     tag = version;
-    hash = "sha256-2Dv4TnSk5AX1L2ZUbWVDfIsh3M3Opv845SmnxYwFyGc=";
+    hash = "sha256-S5DpU0Sw0TOY1SNici6djeTrvg4gehH/a2UCzju1e/s=";
   };
 
   propagatedBuildInputs = [ django ];
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Integration of ViteJS in a Django project";
     homepage = "https://github.com/MrBin99/django-vite";
-    changelog = "https://github.com/MrBin99/django-vite/releases/tag/${version}";
+    changelog = "https://github.com/MrBin99/django-vite/releases/tag/${src.tag}";
     license = licenses.asl20;
     maintainers = with maintainers; [ sephi ];
   };
