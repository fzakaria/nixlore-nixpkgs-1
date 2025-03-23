From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-appconf: 1.0.6 -> 1.1.0
Date: Sun, 23 Mar 2025 19:06:52 +0000
Message-ID: <392485.patch.c4c4165803d6@nixpkgs.nixlore.dev>
In-Reply-To: <392485@nixpkgs.nixlore.dev>
References: <392485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392485/commits/c4c4165803d6bbc718bfa9b8eebe6dc032c575d6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/django-compressor/django-appconf/compare/refs/tags/v1.0.6...v1.1.0

Changelog: https://github.com/django-compressor/django-appconf/blob/v1.1.0/docs/changelog.rst
---
 pkgs/development/python-modules/django-appconf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-appconf/default.nix b/pkgs/development/python-modules/django-appconf/default.nix
index 702ada6cdc1b..fe81b6122f3c 100644
--- a/pkgs/development/python-modules/django-appconf/default.nix
+++ b/pkgs/development/python-modules/django-appconf/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "django-appconf";
-  version = "1.0.6";
+  version = "1.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "django-compressor";
     repo = "django-appconf";
     tag = "v${version}";
-    hash = "sha256-H9MwX5LtHkYN6TshP7rRKlX/iOJZHbQVsZeki95yks4=";
+    hash = "sha256-raK3Q+6cDSOiK5vrgZG65qDUiFOrRhDKxsPOQv/lz8w=";
   };
 
   build-system = [ setuptools ];
