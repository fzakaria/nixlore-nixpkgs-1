From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pydeconz: 119 -> 120
Date: Mon, 24 Mar 2025 16:59:47 +0000
Message-ID: <392780.patch.3b054f124ffe@nixpkgs.nixlore.dev>
In-Reply-To: <392780@nixpkgs.nixlore.dev>
References: <392780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392780/commits/3b054f124ffe84763cef04c8cab7c6eaf2c82a0b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Kane610/deconz/compare/refs/tags/v119...v120

Changelog: https://github.com/Kane610/deconz/releases/tag/v120
---
 pkgs/development/python-modules/pydeconz/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pydeconz/default.nix b/pkgs/development/python-modules/pydeconz/default.nix
index 4970ecb06806..77f5962a4626 100644
--- a/pkgs/development/python-modules/pydeconz/default.nix
+++ b/pkgs/development/python-modules/pydeconz/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "pydeconz";
-  version = "119";
+  version = "120";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -23,12 +23,12 @@ buildPythonPackage rec {
     owner = "Kane610";
     repo = "deconz";
     tag = "v${version}";
-    hash = "sha256-5138YzxutjyFsYyLGLTzeyCISuY8kV4WA0FLML+VeZQ=";
+    hash = "sha256-L9v6j8CFc19TlcFBTm3YCQG1nS78uIUfERB6mfwzMNM=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools==75.6.0" "setuptools" \
+      --replace-fail "setuptools==77.0.3" "setuptools" \
       --replace-fail "wheel==" "wheel>="
   '';
 
