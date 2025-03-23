From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-autocomplete-light: 3.11.0 -> 3.12.1
Date: Sun, 23 Mar 2025 19:05:45 +0000
Message-ID: <392482.patch.d02bcb4e049b@nixpkgs.nixlore.dev>
In-Reply-To: <392482@nixpkgs.nixlore.dev>
References: <392482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392482/commits/d02bcb4e049bbd2afcfad97d37c77e8bc9e047fc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/yourlabs/django-autocomplete-light/compare/refs/tags/3.11.0...3.12.1

Changelog: https://github.com/yourlabs/django-autocomplete-light/blob/3.12.1/CHANGELOG
---
 .../python-modules/django-autocomplete-light/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-autocomplete-light/default.nix b/pkgs/development/python-modules/django-autocomplete-light/default.nix
index 0faec04d3e78..74114267b425 100644
--- a/pkgs/development/python-modules/django-autocomplete-light/default.nix
+++ b/pkgs/development/python-modules/django-autocomplete-light/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "django-autocomplete-light";
-  version = "3.11.0";
+  version = "3.12.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "yourlabs";
     repo = "django-autocomplete-light";
     tag = version;
-    hash = "sha256-Lcl14CVmpDoEdEq49sL4GFtWWqFcVoSjOJOBU7oWeH4=";
+    hash = "sha256-ctNbbmTUgrkLGCo7tgPIJpLn7RmkZSuj54/5RBe/sdA=";
   };
 
   build-system = [ setuptools ];
