From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.hahomematic: 2025.3.0 -> 2025.4.0
Date: Thu, 03 Apr 2025 23:02:39 +0000
Message-ID: <395881.patch.9e5eea331896@nixpkgs.nixlore.dev>
In-Reply-To: <395881@nixpkgs.nixlore.dev>
References: <395881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395881/commits/9e5eea331896feb9fa86c608e0cf90a0377ad88a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/hahomematic/compare/refs/tags/2025.3.0...2025.4.0

Changelog: https://github.com/SukramJ/hahomematic/blob/2025.4.0/changelog.md
---
 pkgs/development/python-modules/hahomematic/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/hahomematic/default.nix b/pkgs/development/python-modules/hahomematic/default.nix
index 10e8e77059c6..354f6882e641 100644
--- a/pkgs/development/python-modules/hahomematic/default.nix
+++ b/pkgs/development/python-modules/hahomematic/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "hahomematic";
-  version = "2025.3.0";
+  version = "2025.4.0";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -26,14 +26,14 @@ buildPythonPackage rec {
     owner = "SukramJ";
     repo = "hahomematic";
     tag = version;
-    hash = "sha256-EnKK+kGnTr5+aDyDIfXI17KkytYi0nMk1NLV/gukOhE=";
+    hash = "sha256-bEMGt53tXJdGIpjP8sZ1VkKH/ky+VVnIF6t+oS/YYlY=";
   };
 
   __darwinAllowLocalNetworking = true;
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools==75.8.2" "setuptools" \
+      --replace-fail "setuptools==78.1.0" "setuptools" \
   '';
 
   build-system = [ setuptools ];
