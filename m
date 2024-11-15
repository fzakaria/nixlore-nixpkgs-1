From: "MadMaurice" <madmaurice@zom.bi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-ninja: 1.3.0 -> 1.3.0-unstable-2024-11-13
Date: Fri, 15 Nov 2024 15:59:51 +0000
Message-ID: <356206.patch.6be7fb37a63d@nixpkgs.nixlore.dev>
In-Reply-To: <356206@nixpkgs.nixlore.dev>
References: <356206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356206/commits/6be7fb37a63d254ba27e29c2732a6ada374723c0
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes build
---
 pkgs/development/python-modules/django-ninja/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-ninja/default.nix b/pkgs/development/python-modules/django-ninja/default.nix
index 4a953cfed3fd..8fbecf4559ac 100644
--- a/pkgs/development/python-modules/django-ninja/default.nix
+++ b/pkgs/development/python-modules/django-ninja/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "django-ninja";
-  version = "1.3.0";
+  version = "1.3.0-unstable-2024-11-13";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -22,8 +22,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "vitalik";
     repo = "django-ninja";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-fPlw9iTt1V8VXd0d5hw1i9LT96BcDkAlpBu9SPPd+hI=";
+    rev = "ee0f27b169fb227e8786bbf9011659f46b2795ea";
+    hash = "sha256-8qjGEo2n0O4WrKqhaBZNSDAW4fTOBg/nX7T4eOoJ+Pw=";
   };
 
   propagatedBuildInputs = [
