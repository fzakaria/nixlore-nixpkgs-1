From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.django_4: 4.2.17 -> 4.2.18
Date: Wed, 15 Jan 2025 13:55:02 +0000
Message-ID: <374067.patch.37153b32d0f9@nixpkgs.nixlore.dev>
In-Reply-To: <374067@nixpkgs.nixlore.dev>
References: <374067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374067/commits/37153b32d0f988fd1d0a497130dbd6780b5aeb64
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.djangoproject.com/en/4.2/releases/4.2.18/
https://www.djangoproject.com/weblog/2025/jan/14/security-releases/

Fixes: CVE-2024-56374
(cherry picked from commit d8c10f07988449084d174abd2f31e314938a49b9)
---
 pkgs/development/python-modules/django/4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django/4.nix b/pkgs/development/python-modules/django/4.nix
index dbb579300ab6..b437a8b75232 100644
--- a/pkgs/development/python-modules/django/4.nix
+++ b/pkgs/development/python-modules/django/4.nix
@@ -44,7 +44,7 @@
 
 buildPythonPackage rec {
   pname = "django";
-  version = "4.2.17";
+  version = "4.2.18";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -53,7 +53,7 @@ buildPythonPackage rec {
     owner = "django";
     repo = "django";
     rev = "refs/tags/${version}";
-    hash = "sha256-G3PAG/fe4yG55699XS8rcWigF92J0Fke1qnUxRqOUnc=";
+    hash = "sha256-aOTfZDJsEfWHXxkvTgyc2E9ye3LpzHG1bJTo40Dke4I=";
   };
 
   patches =
