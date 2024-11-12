From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.sismic: 1.6.7 -> 1.6.8
Date: Tue, 12 Nov 2024 07:16:56 +0000
Message-ID: <355367.patch.b6098e4888a7@nixpkgs.nixlore.dev>
In-Reply-To: <355367@nixpkgs.nixlore.dev>
References: <355367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355367/commits/b6098e4888a7e38d302b072fe14efb9a06fd8ad2
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sismic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sismic/default.nix b/pkgs/development/python-modules/sismic/default.nix
index 0a6cd34b3856..2453723727b1 100644
--- a/pkgs/development/python-modules/sismic/default.nix
+++ b/pkgs/development/python-modules/sismic/default.nix
@@ -11,7 +11,7 @@
 }:
 
 let
-  version = "1.6.7";
+  version = "1.6.8";
 in
 buildPythonPackage {
   pname = "sismic";
@@ -24,7 +24,7 @@ buildPythonPackage {
     owner = "AlexandreDecan";
     repo = "sismic";
     rev = "refs/tags/${version}";
-    hash = "sha256-EP78Wc2f6AKqbGBW8wVP0wogEbTo0ndjlRRd+fsUvCo=";
+    hash = "sha256-0g39jJI3UIniJY/oHQMZ53GCOJIbqdVeOED9PWxlw6E=";
   };
 
   pythonRelaxDeps = [ "behave" ];
