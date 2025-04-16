From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.censys: 2.2.16 -> 2.2.17
Date: Wed, 16 Apr 2025 08:17:38 +0000
Message-ID: <399117.patch.51adcc1ff627@nixpkgs.nixlore.dev>
In-Reply-To: <399117@nixpkgs.nixlore.dev>
References: <399117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399117/commits/51adcc1ff627ae27f315b9c752c7a48e2b4cdd3c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/censys/censys-python/compare/refs/tags/v2.2.16...refs/tags/v2.2.17

Changelog: https://github.com/censys/censys-python/releases/tag/v2.2.17
---
 pkgs/development/python-modules/censys/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/censys/default.nix b/pkgs/development/python-modules/censys/default.nix
index 62defd84ef41..cd194b0aa219 100644
--- a/pkgs/development/python-modules/censys/default.nix
+++ b/pkgs/development/python-modules/censys/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "censys";
-  version = "2.2.16";
+  version = "2.2.17";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "censys";
     repo = "censys-python";
     tag = "v${version}";
-    hash = "sha256-OP7+jSt4xS71Kcjy5hFzeZ5rlTPtDx22rPr3UwjI5dk=";
+    hash = "sha256-1V7IeaV7Ro1q5UyD2DDetunaRO2L4UbF1VODg5ktqKs=";
   };
 
   build-system = [ poetry-core ];
