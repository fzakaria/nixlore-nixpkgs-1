From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.django-picklefield: 3.2.0 -> 3.3.0
Date: Sun, 23 Mar 2025 18:48:49 +0000
Message-ID: <392476.patch.c5f46fffc356@nixpkgs.nixlore.dev>
In-Reply-To: <392476@nixpkgs.nixlore.dev>
References: <392476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392476/commits/c5f46fffc3562c9b4ac942157bcb64447a2de25a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gintas/django-picklefield/compare/v3.2.0...v3.3.0
---
 .../development/python-modules/django-picklefield/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-picklefield/default.nix b/pkgs/development/python-modules/django-picklefield/default.nix
index 25b9e1c34c8d..c6831b1e86a1 100644
--- a/pkgs/development/python-modules/django-picklefield/default.nix
+++ b/pkgs/development/python-modules/django-picklefield/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "django-picklefield";
-  version = "3.2.0";
+  version = "3.3.0";
   format = "setuptools";
 
   # The PyPi source doesn't contain tests
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "gintas";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-UMMbJoSHWcdumZOFPhKNUjThGzU/8nhP2J8YsDjgbHo=";
+    sha256 = "sha256-/H6spsf2fmJdg5RphD8a4YADggr+5d+twuLoFMfyEac=";
   };
 
   propagatedBuildInputs = [ django ];
