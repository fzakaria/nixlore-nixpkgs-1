From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.django-annoying: 0.10.7 -> 0.10.8
Date: Thu, 24 Apr 2025 10:21:40 +0000
Message-ID: <401391.patch.0a89065c71ef@nixpkgs.nixlore.dev>
In-Reply-To: <401391@nixpkgs.nixlore.dev>
References: <401391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401391/commits/0a89065c71ef4b0d037aab17617e710af482f45a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/skorokithakis/django-annoying/compare/refs/tags/v0.10.7...refs/tags/v0.10.8

Changelog: https://github.com/skorokithakis/django-annoying/releases/tag/v$version
---
 pkgs/development/python-modules/django-annoying/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-annoying/default.nix b/pkgs/development/python-modules/django-annoying/default.nix
index f244112f0d1b..b8cdb8a5667d 100644
--- a/pkgs/development/python-modules/django-annoying/default.nix
+++ b/pkgs/development/python-modules/django-annoying/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "django-annoying";
-  version = "0.10.7";
+  version = "0.10.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "skorokithakis";
     repo = "django-annoying";
     tag = "v${version}";
-    hash = "sha256-lEl9k2DOJUiCxiSp1xWIGsKbZ9iJlNWr3mxTXlKXbt4=";
+    hash = "sha256-zBOHVar4iKb+BioIwmDosNZKi/0YcjYfBusn0Lv8pMw=";
   };
 
   build-system = [ setuptools ];
