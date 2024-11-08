From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] python3Packages.hass-nabucasa: 1.7.0 -> 1.12.0
Date: Fri, 08 Nov 2024 22:41:01 +0000
Message-ID: <354622.patch.f57e2e1fb316@nixpkgs.nixlore.dev>
In-Reply-To: <354622@nixpkgs.nixlore.dev>
References: <354622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354622/commits/f57e2e1fb316bf50879473cfefdff1bb9f9b4ab7
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nabucasa/hass-nabucasa/compare/1.7.0...1.12.0

Changelog: https://github.com/NabuCasa/hass-nabucasa/releases/tag/1.12.0
---
 pkgs/development/python-modules/hass-nabucasa/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/hass-nabucasa/default.nix b/pkgs/development/python-modules/hass-nabucasa/default.nix
index a5af8eb18d02..9c615e7063cf 100644
--- a/pkgs/development/python-modules/hass-nabucasa/default.nix
+++ b/pkgs/development/python-modules/hass-nabucasa/default.nix
@@ -11,8 +11,8 @@
   fetchFromGitHub,
   freezegun,
   grpcio,
+  icmplib,
   josepy,
-  litellm,
   pycognito,
   pyjwt,
   pytest-aiohttp,
@@ -32,7 +32,7 @@
 
 buildPythonPackage rec {
   pname = "hass-nabucasa";
-  version = "1.7.0";
+  version = "1.12.0";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -41,7 +41,7 @@ buildPythonPackage rec {
     owner = "nabucasa";
     repo = "hass-nabucasa";
     tag = version;
-    hash = "sha256-22DCn6ITrpH4bevAvfogA1f4llwuk5vIn3rKieedVfg=";
+    hash = "sha256-hBfO/dHsoMwUKcJf+6wGmS2+GWXauMu5FC527X3Ygow=";
   };
 
   postPatch = ''
@@ -65,8 +65,8 @@ buildPythonPackage rec {
     ciso8601
     cryptography
     grpcio
+    icmplib
     josepy
-    litellm
     pycognito
     pyjwt
     sentence-stream
