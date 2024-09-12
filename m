From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aiotankerkoenig: 0.4.1 -> 0.4.2
Date: Thu, 12 Sep 2024 21:13:47 +0000
Message-ID: <341448.patch.7d3e4af3bb0d@nixpkgs.nixlore.dev>
In-Reply-To: <341448@nixpkgs.nixlore.dev>
References: <341448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341448/commits/7d3e4af3bb0d9dad535ac20208bfa3fa733c4035
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jpbede/aiotankerkoenig/compare/refs/tags/v0.4.1...v0.4.2

Changelog: https://github.com/jpbede/aiotankerkoenig/releases/tag/v0.4.2
---
 pkgs/development/python-modules/aiotankerkoenig/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiotankerkoenig/default.nix b/pkgs/development/python-modules/aiotankerkoenig/default.nix
index a1a2fd247171..a82a963419cc 100644
--- a/pkgs/development/python-modules/aiotankerkoenig/default.nix
+++ b/pkgs/development/python-modules/aiotankerkoenig/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "aiotankerkoenig";
-  version = "0.4.1";
+  version = "0.4.2";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "jpbede";
     repo = "aiotankerkoenig";
     rev = "refs/tags/v${version}";
-    hash = "sha256-BB1Cy4Aji5m06LlNj03as4CWF8RcYKAYy4oxPomOP68=";
+    hash = "sha256-WRR4CLVkHN1JR4rwNu0ULoiu0zO0M2YdvCHYp0Tt9VU=";
   };
 
   postPatch = ''
