From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/96] python313Packages.pydevccu: 0.1.9 -> 0.1.10
Date: Wed, 05 Feb 2025 19:51:39 +0000
Message-ID: <379685.patch.ab6d8aeb3131@nixpkgs.nixlore.dev>
In-Reply-To: <379685@nixpkgs.nixlore.dev>
References: <379685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379685/commits/ab6d8aeb31318cbcf3b8416b4376f49399e1ec69
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/pydevccu/compare/refs/tags/0.1.9...0.1.10

Changelog: https://github.com/SukramJ/pydevccu/releases/tag/0.1.10
---
 pkgs/development/python-modules/pydevccu/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pydevccu/default.nix b/pkgs/development/python-modules/pydevccu/default.nix
index e849fd96974f..dc96c6b41d57 100644
--- a/pkgs/development/python-modules/pydevccu/default.nix
+++ b/pkgs/development/python-modules/pydevccu/default.nix
@@ -8,16 +8,16 @@
 
 buildPythonPackage rec {
   pname = "pydevccu";
-  version = "0.1.9";
+  version = "0.1.10";
   pyproject = true;
 
-  disabled = pythonOlder "3.12";
+  disabled = pythonOlder "3.13";
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "pydevccu";
     tag = version;
-    hash = "sha256-s1u9+w0sPpXuqAET4k5VPWP+VoPqB08dZa9oY4UFXc8=";
+    hash = "sha256-MUMJjFCBJx1rps+/1Wx8RVmlA3Y4Cgflljs2u4nRMBk=";
   };
 
   postPatch = ''
