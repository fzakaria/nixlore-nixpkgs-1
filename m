From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.django-simple-history: 3.7.0 -> 3.9.0
Date: Wed, 12 Feb 2025 16:34:27 +0000
Message-ID: <381500.patch.4b13d16cb0cb@nixpkgs.nixlore.dev>
In-Reply-To: <381500@nixpkgs.nixlore.dev>
References: <381500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381500/commits/4b13d16cb0cbef17c0f67fb2a31edfb1ea46d1be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-simple-history/default.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-simple-history/default.nix b/pkgs/development/python-modules/django-simple-history/default.nix
index 3e5d8c50bb4c..c6b278694312 100644
--- a/pkgs/development/python-modules/django-simple-history/default.nix
+++ b/pkgs/development/python-modules/django-simple-history/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "django-simple-history";
-  version = "3.7.0";
+  version = "3.9.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "jazzband";
     repo = "django-simple-history";
     tag = version;
-    hash = "sha256-bPdMdtiEDRvRD00ZBwUQkeCDKCx2SW65+FsbuMwVdK0=";
+    hash = "sha256-df6AWyliKSqKH0yacpHgGZXNvmjiJuFJWoJ7502IMB4=";
   };
 
   build-system = [
@@ -43,7 +43,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Module to store Django model state on every create/update/delete";
     homepage = "https://github.com/jazzband/django-simple-history/";
-    changelog = "https://github.com/jazzband/django-simple-history/releases/tag/${version}";
+    changelog = "https://github.com/jazzband/django-simple-history/releases/tag/${src.tag}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ derdennisop ];
   };
