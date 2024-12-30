From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python313Packages.libbs: 2.8.0 -> 2.11.1
Date: Mon, 30 Dec 2024 05:26:52 +0000
Message-ID: <369305.patch.debdb685461e@nixpkgs.nixlore.dev>
In-Reply-To: <369305@nixpkgs.nixlore.dev>
References: <369305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369305/commits/debdb685461e9db63ba615ec5504eb9fbd8455b2
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/binsync/libbs/compare/refs/tags/v2.8.0...v2.11.1

Changelog: https://github.com/binsync/libbs/releases/tag/v2.11.1
---
 pkgs/development/python-modules/libbs/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libbs/default.nix b/pkgs/development/python-modules/libbs/default.nix
index 8f004b52fa4e..3fb3de5bd5f8 100644
--- a/pkgs/development/python-modules/libbs/default.nix
+++ b/pkgs/development/python-modules/libbs/default.nix
@@ -5,6 +5,7 @@
   filelock,
   ghidra-bridge,
   jfx-bridge,
+  networkx,
   platformdirs,
   prompt-toolkit,
   psutil,
@@ -19,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "libbs";
-  version = "2.8.0";
+  version = "2.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "binsync";
     repo = "libbs";
     tag = "v${version}";
-    hash = "sha256-YCLl5e/ecZQ6MZwQ9FRDtBHLwG5DltYSaH5q4Xy5D0M=";
+    hash = "sha256-hYRRmnxA6K7O6suaP1eGRnY89gok3JNNsL70XRGWYBU=";
   };
 
   build-system = [ setuptools ];
@@ -35,6 +36,7 @@ buildPythonPackage rec {
     filelock
     ghidra-bridge
     jfx-bridge
+    networkx
     platformdirs
     prompt-toolkit
     psutil
