From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/49] home-assistant.frontend: 20240809.0 -> 20240904.0
Date: Sun, 01 Sep 2024 02:37:39 +0000
Message-ID: <338722.patch.a747de913a62@nixpkgs.nixlore.dev>
In-Reply-To: <338722@nixpkgs.nixlore.dev>
References: <338722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338722/commits/a747de913a62ee25af6ff531d7a9db8de4f04903
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/home-assistant/frontend/releases/tag/20240828.0
           https://github.com/home-assistant/frontend/releases/tag/20240829.0
           https://github.com/home-assistant/frontend/releases/tag/20240902.0
           https://github.com/home-assistant/frontend/releases/tag/20240903.1
           https://github.com/home-assistant/frontend/releases/tag/20240904.0
---
 pkgs/servers/home-assistant/frontend.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/frontend.nix b/pkgs/servers/home-assistant/frontend.nix
index 480b23216e3f..ab59b8107de2 100644
--- a/pkgs/servers/home-assistant/frontend.nix
+++ b/pkgs/servers/home-assistant/frontend.nix
@@ -4,7 +4,7 @@ buildPythonPackage rec {
   # the frontend version corresponding to a specific home-assistant version can be found here
   # https://github.com/home-assistant/home-assistant/blob/master/homeassistant/components/frontend/manifest.json
   pname = "home-assistant-frontend";
-  version = "20240809.0";
+  version = "20240904.0";
   format = "wheel";
 
   src = fetchPypi {
@@ -12,7 +12,7 @@ buildPythonPackage rec {
     pname = "home_assistant_frontend";
     dist = "py3";
     python = "py3";
-    hash = "sha256-PVW/W6/a/kbhbGw35/+AHvjAn1Xq3dW5nslMJWsDgv4=";
+    hash = "sha256-UauRL6AbyQgk7av1AuE49nlWEkuRRQxQykFHeo3ZpGU=";
   };
 
   # there is nothing to strip in this package
@@ -22,6 +22,7 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = with lib; {
+    changelog = "https://github.com/home-assistant/frontend/releases/tag/${version}";
     description = "Frontend for Home Assistant";
     homepage = "https://github.com/home-assistant/frontend";
     license = licenses.asl20;
