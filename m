From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.django-simple-history: 3.5.0 -> 3.6.0
Date: Tue, 28 May 2024 00:06:56 +0000
Message-ID: <315212.patch.f857c20cf8f3@nixpkgs.nixlore.dev>
In-Reply-To: <315212@nixpkgs.nixlore.dev>
References: <315212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315212/commits/f857c20cf8f3aab6e89aaf221b3210db6d2ab759
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-simple-history/default.nix       | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-simple-history/default.nix b/pkgs/development/python-modules/django-simple-history/default.nix
index 3714914bc95a..60ea89c37e5b 100644
--- a/pkgs/development/python-modules/django-simple-history/default.nix
+++ b/pkgs/development/python-modules/django-simple-history/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   django,
   fetchFromGitHub,
-  pytest-django,
   python,
   pythonOlder,
   setuptools-scm,
@@ -11,8 +10,8 @@
 
 buildPythonPackage rec {
   pname = "django-simple-history";
-  version = "3.5.0";
-  format = "setuptools";
+  version = "3.6.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -20,7 +19,7 @@ buildPythonPackage rec {
     owner = "jazzband";
     repo = "django-simple-history";
     rev = "refs/tags/${version}";
-    hash = "sha256-BW/F+RBf1KvwGRY9IK00+n69Jtx/ndEuvpHSi8/odSE=";
+    hash = "sha256-OML94jOf0GpTM+kcDX8buP+ESk3+4WOeMDuHrax7zMM=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
