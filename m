From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aiomealie: 0.9.5 -> 0.9.6
Date: Sat, 14 Jun 2025 06:42:07 +0000
Message-ID: <416606.patch.686120f99336@nixpkgs.nixlore.dev>
In-Reply-To: <416606@nixpkgs.nixlore.dev>
References: <416606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416606/commits/686120f993364ddd5e2abee249d8b71ebc6a02d9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/joostlek/python-mealie/compare/refs/tags/v0.9.5...refs/tags/v0.9.6

Changelog: https://github.com/joostlek/python-mealie/releases/tag/v0.9.6
---
 pkgs/development/python-modules/aiomealie/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiomealie/default.nix b/pkgs/development/python-modules/aiomealie/default.nix
index 7ed0e7fb239e..e9c9abfab5ea 100644
--- a/pkgs/development/python-modules/aiomealie/default.nix
+++ b/pkgs/development/python-modules/aiomealie/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "aiomealie";
-  version = "0.9.5";
+  version = "0.9.6";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "joostlek";
     repo = "python-mealie";
     tag = "v${version}";
-    hash = "sha256-hcHXX95d9T/jJMqHkikWN8ZdM5MRxJxhH575U3KDXxY=";
+    hash = "sha256-jjqukg8x5CDatEcmEAEdWtRrIa/6+iaiFYGRYUg40Dg=";
   };
 
   build-system = [ poetry-core ];
