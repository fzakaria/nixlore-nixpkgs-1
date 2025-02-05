From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aiotankerkoenig: 0.4.2 -> 0.5.0
Date: Wed, 05 Feb 2025 10:16:11 +0000
Message-ID: <379555.patch.30155a2635b4@nixpkgs.nixlore.dev>
In-Reply-To: <379555@nixpkgs.nixlore.dev>
References: <379555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379555/commits/30155a2635b42d99a373b29a13ca30323dabb892
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jpbede/aiotankerkoenig/compare/refs/tags/v0.4.2...v0.5.0

Changelog: https://github.com/jpbede/aiotankerkoenig/releases/tag/v0.5.0
---
 pkgs/development/python-modules/aiotankerkoenig/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiotankerkoenig/default.nix b/pkgs/development/python-modules/aiotankerkoenig/default.nix
index f432c6b5fd86..11138e06768c 100644
--- a/pkgs/development/python-modules/aiotankerkoenig/default.nix
+++ b/pkgs/development/python-modules/aiotankerkoenig/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "aiotankerkoenig";
-  version = "0.4.2";
+  version = "0.5.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "jpbede";
     repo = "aiotankerkoenig";
     tag = "v${version}";
-    hash = "sha256-WRR4CLVkHN1JR4rwNu0ULoiu0zO0M2YdvCHYp0Tt9VU=";
+    hash = "sha256-5rxK6K10kUWEq3RMN8ojQhoy+w7NNbh/9+v8Jl7w4Ak=";
   };
 
   postPatch = ''
