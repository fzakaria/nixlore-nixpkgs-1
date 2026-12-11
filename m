From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] esphome: 2026.11.2 -> 2026.11.3
Date: Fri, 11 Dec 2026 18:38:19 +0000
Message-ID: <600956.patch.352e703e1db8@nixpkgs.nixlore.dev>
In-Reply-To: <600956@nixpkgs.nixlore.dev>
References: <600956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600956/commits/352e703e1db8d771994261aec4361abe53b6af49
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/esphome/esphome/compare/2026.11.2...2026.11.3

Changelog: https://github.com/esphome/esphome/releases/tag/2026.11.3
---
 pkgs/by-name/es/esphome/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index 2f59d24c46a1..2728db7a8840 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -20,14 +20,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "esphome";
-  version = "2026.11.2";
+  version = "2026.11.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "esphome";
     repo = "esphome";
     tag = finalAttrs.version;
-    hash = "sha256-X9kaWl3hKOlIR2yYj477AwHVtacaaWJUTqczTSkV320=";
+    hash = "sha256-Dpcwsl1jL5xEO6DbEXox2DvwvWSKWv8MCpuc+yajNoc=";
   };
 
   patches = [
