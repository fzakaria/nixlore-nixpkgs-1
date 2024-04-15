From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] python312Packages.django-bootstrap4: 24.1 -> 24.3
Date: Mon, 15 Apr 2024 06:29:21 +0000
Message-ID: <304192.patch.c546510bf8e8@nixpkgs.nixlore.dev>
In-Reply-To: <304192@nixpkgs.nixlore.dev>
References: <304192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304192/commits/c546510bf8e82fddedd72dfc5166a9652707e2b3
X-GitHub-Login: mrgiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zostera/django-bootstrap4/blob/refs/tags/v24.3/CHANGELOG.md
---
 pkgs/development/python-modules/django-bootstrap4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-bootstrap4/default.nix b/pkgs/development/python-modules/django-bootstrap4/default.nix
index b0a11d9044d3..d148162b9ab0 100644
--- a/pkgs/development/python-modules/django-bootstrap4/default.nix
+++ b/pkgs/development/python-modules/django-bootstrap4/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "django-bootstrap4";
-  version = "24.1";
+  version = "24.3";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "zostera";
     repo = "django-bootstrap4";
     rev = "refs/tags/v${version}";
-    hash = "sha256-TCHie5h/VRJ9NSg7wKnWotFHm328kxIp+xFXEa8wL1c=";
+    hash = "sha256-sZY/0f1PbYQu9fN65H6H7xLvsdE9AXK0cMt9TyAKuUw=";
   };
 
   nativeBuildInputs = [
