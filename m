From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.imap-tools: 1.7.4 -> 1.8.0
Date: Wed, 11 Dec 2024 18:18:38 +0000
Message-ID: <364304.patch.dc9c6c0485ad@nixpkgs.nixlore.dev>
In-Reply-To: <364304@nixpkgs.nixlore.dev>
References: <364304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364304/commits/dc9c6c0485adc211dd6dcf0c213e844915a22e55
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ikvk/imap_tools/compare/refs/tags/v1.7.4...v1.8.0

Changelog: https://github.com/ikvk/imap_tools/blob/v1.8.0/docs/release_notes.rst
---
 pkgs/development/python-modules/imap-tools/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/imap-tools/default.nix b/pkgs/development/python-modules/imap-tools/default.nix
index c6c0f3f43897..5a65a0741a6c 100644
--- a/pkgs/development/python-modules/imap-tools/default.nix
+++ b/pkgs/development/python-modules/imap-tools/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
   setuptools,
   pytestCheckHook,
@@ -9,17 +8,14 @@
 
 buildPythonPackage rec {
   pname = "imap-tools";
-  version = "1.7.4";
-
-  disabled = pythonOlder "3.5";
-
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ikvk";
     repo = "imap_tools";
     rev = "refs/tags/v${version}";
-    hash = "sha256-2qSmnJnjwXNysUh0xeXshLZklCIOd92aM3gXtL8JhlI=";
+    hash = "sha256-6Vhzwpb5DiSuF1LPUgkE+EfKMkAR4/Ld26zzj2r1/Ic=";
   };
 
   build-system = [ setuptools ];
