From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioengiebelgium: 0.14.0 -> 0.16.0
Date: Sat, 12 Dec 2026 13:13:13 +0000
Message-ID: <601340.patch.09f8b9dfca93@nixpkgs.nixlore.dev>
In-Reply-To: <601340@nixpkgs.nixlore.dev>
References: <601340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601340/commits/09f8b9dfca930e4c37303cc5dcb4980830e035b6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/DaanVervacke/aioengiebelgium/compare/v0.14.0...v0.16.0

Changelog: https://github.com/DaanVervacke/aioengiebelgium/blob/v0.16.0/CHANGELOG.md
---
 pkgs/development/python-modules/aioengiebelgium/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioengiebelgium/default.nix b/pkgs/development/python-modules/aioengiebelgium/default.nix
index fbb41b1bfa14..67ed436f12fb 100644
--- a/pkgs/development/python-modules/aioengiebelgium/default.nix
+++ b/pkgs/development/python-modules/aioengiebelgium/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioengiebelgium";
-  version = "0.14.0";
+  version = "0.16.0";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -23,7 +23,7 @@ buildPythonPackage (finalAttrs: {
     owner = "DaanVervacke";
     repo = "aioengiebelgium";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wcDkloLyVL9glIWuGib554PYNCD5A4+1en2hx2lxDHI=";
+    hash = "sha256-0malXQS5aeERDe9HtGeOT8M2wlstveG2S5P89feWXv8=";
   };
 
   build-system = [ uv-build ];
