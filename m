From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.hass-nabucasa: 0.90.0 -> 0.91.0
Date: Thu, 13 Feb 2025 14:42:53 +0000
Message-ID: <381780.patch.08e10da8adc4@nixpkgs.nixlore.dev>
In-Reply-To: <381780@nixpkgs.nixlore.dev>
References: <381780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381780/commits/08e10da8adc4d5ff26ad96137f1e4859674f1f22
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nabucasa/hass-nabucasa/compare/refs/tags/0.90.0...0.91.0

Changelog: https://github.com/NabuCasa/hass-nabucasa/releases/tag/0.91.0
---
 pkgs/development/python-modules/hass-nabucasa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hass-nabucasa/default.nix b/pkgs/development/python-modules/hass-nabucasa/default.nix
index 5a60e8a71fff..6fe4105b58f6 100644
--- a/pkgs/development/python-modules/hass-nabucasa/default.nix
+++ b/pkgs/development/python-modules/hass-nabucasa/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "hass-nabucasa";
-  version = "0.90.0";
+  version = "0.91.0";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     owner = "nabucasa";
     repo = "hass-nabucasa";
     tag = version;
-    hash = "sha256-OP+KUh0WsE6I0hKUvUBHhzrLCKM7jc5GhO++9OrLh4s=";
+    hash = "sha256-ckTi4LA8uyDnK5s4sju8uGTgFy6fpgRLzFQokpUD5LQ=";
   };
 
   pythonRelaxDeps = [ "acme" ];
