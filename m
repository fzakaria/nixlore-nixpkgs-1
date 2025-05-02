From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] python313Packages.leaone-ble: 0.1.0 -> 0.3.0
Date: Fri, 02 May 2025 15:56:44 +0000
Message-ID: <403659.patch.83906e913678@nixpkgs.nixlore.dev>
In-Reply-To: <403659@nixpkgs.nixlore.dev>
References: <403659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403659/commits/83906e9136782ae0875219024d5150345904c70a
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bluetooth-devices/leaone-ble/compare/refs/tags/v0.1.0...refs/tags/v0.3.0

Changelog: https://github.com/bluetooth-devices/leaone-ble/blob/refs/tags/v0.3.0/CHANGELOG.md
---
 pkgs/development/python-modules/leaone-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/leaone-ble/default.nix b/pkgs/development/python-modules/leaone-ble/default.nix
index fa8246f35f45..9dfab5e264ca 100644
--- a/pkgs/development/python-modules/leaone-ble/default.nix
+++ b/pkgs/development/python-modules/leaone-ble/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "leaone-ble";
-  version = "0.1.0";
+  version = "0.3.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "bluetooth-devices";
     repo = "leaone-ble";
     tag = "v${version}";
-    hash = "sha256-usFjI0zU89dEAbmx9mVemoxlYS8mmLTKIMhH26Rvkeg=";
+    hash = "sha256-96TOjjz4EkHAnzL53BIR+PifkyrEig/0r+mIfnwc0hE=";
   };
 
   build-system = [ poetry-core ];
