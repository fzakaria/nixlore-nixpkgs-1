From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django_5: 5.0.5 -> 5.0.7
Date: Wed, 10 Jul 2024 22:05:44 +0000
Message-ID: <326201.patch.d93d40d89a65@nixpkgs.nixlore.dev>
In-Reply-To: <326201@nixpkgs.nixlore.dev>
References: <326201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326201/commits/d93d40d89a65adcf03d5c34b2bcb2fd676b4322f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.djangoproject.com/en/5.0/releases/5.0.7/
https://www.djangoproject.com/weblog/2024/jul/09/security-releases/

Fixes: CVE-2024-38875, CVE-2024-39329, CVE-2024-39330, CVE-2024-39614
(cherry picked from commit e8e6d48cfd7b436ba1c90031169d1b943fb4e4ff)
---
 pkgs/development/python-modules/django/5.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django/5.nix b/pkgs/development/python-modules/django/5.nix
index ba599684fd71..805fbe0e9fa0 100644
--- a/pkgs/development/python-modules/django/5.nix
+++ b/pkgs/development/python-modules/django/5.nix
@@ -45,7 +45,7 @@
 
 buildPythonPackage rec {
   pname = "django";
-  version = "5.0.5";
+  version = "5.0.7";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -54,7 +54,7 @@ buildPythonPackage rec {
     owner = "django";
     repo = "django";
     rev = "refs/tags/${version}";
-    hash = "sha256-0/AbPmTl38E9BpHVKs0r79fISjEa1d4XO/se1pA7zxg=";
+    hash = "sha256-g2Y8kcfYUjykZ7Y6JEsNW/jw6chMLLYpQlgdTFt7HmM=";
   };
 
   patches =
