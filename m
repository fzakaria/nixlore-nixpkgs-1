From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.peblar: 0.3.3 -> 0.4.0
Date: Sun, 05 Jan 2025 19:32:17 +0000
Message-ID: <371229.patch.cc2a40aea166@nixpkgs.nixlore.dev>
In-Reply-To: <371229@nixpkgs.nixlore.dev>
References: <371229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371229/commits/cc2a40aea166e70ceb53cf8b183d9fd2f08fe23e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/frenck/python-peblar/compare/refs/tags/v0.3.3...v0.4.0

Changelog: https://github.com/frenck/python-peblar/releases/tag/v0.4.0
---
 pkgs/development/python-modules/peblar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/peblar/default.nix b/pkgs/development/python-modules/peblar/default.nix
index 4da178a76c50..c763b51bc68f 100644
--- a/pkgs/development/python-modules/peblar/default.nix
+++ b/pkgs/development/python-modules/peblar/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "peblar";
-  version = "0.3.3";
+  version = "0.4.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     owner = "frenck";
     repo = "python-peblar";
     tag = "v${version}";
-    hash = "sha256-Shusro3KspiMg44DaFW8sOoiRB0mvEZXh4x6/AmJXgQ=";
+    hash = "sha256-cHb/VTaa7tkePqV7eLpDSxrnY8hAnjshwtwyWmJnt/4=";
   };
 
   postPatch = ''
