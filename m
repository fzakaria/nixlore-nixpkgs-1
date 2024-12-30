From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aiopegelonline: 0.1.0 -> 0.1.1
Date: Mon, 30 Dec 2024 10:07:53 +0000
Message-ID: <369343.patch.789b51939b8e@nixpkgs.nixlore.dev>
In-Reply-To: <369343@nixpkgs.nixlore.dev>
References: <369343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369343/commits/789b51939b8e32636e21768edafe25117e5214e0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mib1185/aiopegelonline/compare/refs/tags/v0.1.0...v0.1.1

Changelog: https://github.com/mib1185/aiopegelonline/releases/tag/v0.1.1
---
 pkgs/development/python-modules/aiopegelonline/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiopegelonline/default.nix b/pkgs/development/python-modules/aiopegelonline/default.nix
index 22155156a474..f5d48b63b40d 100644
--- a/pkgs/development/python-modules/aiopegelonline/default.nix
+++ b/pkgs/development/python-modules/aiopegelonline/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "aiopegelonline";
-  version = "0.1.0";
+  version = "0.1.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -21,12 +21,12 @@ buildPythonPackage rec {
     owner = "mib1185";
     repo = "aiopegelonline";
     rev = "refs/tags/v${version}";
-    hash = "sha256-gY/+hifDFjHlpGUx8jgEpfIztEDZezWywZlRvLRBoX4=";
+    hash = "sha256-kDz+q4Y6ImgXbY7OSC/PKXPtKdktixW+ee51xHMX9o4=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools==69.2.0" "setuptools"
+      --replace-fail "setuptools==75.6.0" "setuptools"
   '';
 
   build-system = [ setuptools ];
