From: "Anders Pearson" <anders@thraxil.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.platformdirs: 4.2.2 -> 4.3.6
Date: Mon, 14 Oct 2024 17:53:56 +0000
Message-ID: <348586.patch.a611299a444d@nixpkgs.nixlore.dev>
In-Reply-To: <348586@nixpkgs.nixlore.dev>
References: <348586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348586/commits/a611299a444d135924357fcd18a014eb1fec9839
X-GitHub-Login: thraxil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

simple version bump

https://github.com/tox-dev/platformdirs/releases
---
 pkgs/development/python-modules/platformdirs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/platformdirs/default.nix b/pkgs/development/python-modules/platformdirs/default.nix
index 4a91f11da2a2..89ec53073e43 100644
--- a/pkgs/development/python-modules/platformdirs/default.nix
+++ b/pkgs/development/python-modules/platformdirs/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "platformdirs";
-  version = "4.2.2";
+  version = "4.3.6";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "platformdirs";
     repo = "platformdirs";
     rev = "refs/tags/${version}";
-    hash = "sha256-WsHB+Si8RnJ9b8dYA9m7YRin3UYdJlL1v6/v8SExXtY=";
+    hash = "sha256-Zo1fEqiUbrI3pbVp3ndjV8gd+sbcGgUm1PJhQudmiMQ=";
   };
 
   build-system = [
