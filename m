From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] python3Packages.nh3: 0.3.7 -> 0.3.8
Date: Sat, 12 Dec 2026 15:19:21 +0000
Message-ID: <601400.patch.9fb8b05b2ce5@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/9fb8b05b2ce5ecb08f98d8507bd243cc3c7bc07d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151921.jLUbhMx-bno81__ce2OQ1mGc2WbvltJ0g2CBkBWs4Sw@z>

Diff: https://github.com/messense/nh3/compare/v0.3.7...v0.3.8

Changelog: https://github.com/messense/nh3/releases/tag/v0.3.8
---
 pkgs/development/python-modules/nh3/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/nh3/default.nix b/pkgs/development/python-modules/nh3/default.nix
index e165e1c45198..f70402be9bd9 100644
--- a/pkgs/development/python-modules/nh3/default.nix
+++ b/pkgs/development/python-modules/nh3/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nh3";
-  version = "0.3.7";
+  version = "0.3.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "messense";
     repo = "nh3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ta3si1wiRmKQbpbDiu7+WM2pa1AfK3pYSd+Hf8xL5ss=";
+    hash = "sha256-FXtVtnugEG3NIx2ljOENLSX6gR42XDvPs/PX/GfK6zo=";
   };
 
   build-system = with rustPlatform; [
@@ -25,7 +25,7 @@ buildPythonPackage (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-Fp8DaZp5LdaqPH9HUExxdjSJlM0IkkkZn0Owc4k4G0c=";
+    hash = "sha256-g1q3o7sjzgiUy/ayuHvIR+rJ5bCeArbYhg1bBaQe+3c=";
   };
 
   nativeCheckInputs = [
