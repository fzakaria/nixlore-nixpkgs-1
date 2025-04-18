From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.inkbird-ble: 0.10.1 -> 0.13.0
Date: Fri, 18 Apr 2025 08:46:47 +0000
Message-ID: <399678.patch.ba9ef5d509ff@nixpkgs.nixlore.dev>
In-Reply-To: <399678@nixpkgs.nixlore.dev>
References: <399678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399678/commits/ba9ef5d509ff9b093f958d4d0c4810765d41635e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/inkbird-ble/compare/refs/tags/v0.10.1...refs/tags/v0.13.0

Changelog: https://github.com/Bluetooth-Devices/inkbird-ble/blob/v0.13.0/CHANGELOG.md
---
 pkgs/development/python-modules/inkbird-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/inkbird-ble/default.nix b/pkgs/development/python-modules/inkbird-ble/default.nix
index 62397baf4f0d..a1c8dbd08be8 100644
--- a/pkgs/development/python-modules/inkbird-ble/default.nix
+++ b/pkgs/development/python-modules/inkbird-ble/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "inkbird-ble";
-  version = "0.10.1";
+  version = "0.13.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "Bluetooth-Devices";
     repo = "inkbird-ble";
     tag = "v${version}";
-    hash = "sha256-i6Vr8dl0svMew7uJrWp11EkVFU01uAHkGvUUr1ecfRw=";
+    hash = "sha256-zK40w7Tbh5ugW5W9J2EsieZWmv0qHRGn+bhzQepu40M=";
   };
 
   build-system = [ poetry-core ];
