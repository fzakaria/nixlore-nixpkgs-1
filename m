From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python313Packages.bluemaestro-ble: 0.2.3 -> 0.4.1
Date: Fri, 02 May 2025 15:56:26 +0000
Message-ID: <403659.patch.e0b96070bb07@nixpkgs.nixlore.dev>
In-Reply-To: <403659@nixpkgs.nixlore.dev>
References: <403659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403659/commits/e0b96070bb07d94dff88b135d5f4333846616e85
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/bluemaestro-ble/compare/refs/tags/v0.2.3...refs/tags/v0.4.1

Changelog: https://github.com/Bluetooth-Devices/bluemaestro-ble/blob/v0.4.1/CHANGELOG.md
---
 pkgs/development/python-modules/bluemaestro-ble/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/bluemaestro-ble/default.nix b/pkgs/development/python-modules/bluemaestro-ble/default.nix
index a5cf37597746..a474f8cb7e85 100644
--- a/pkgs/development/python-modules/bluemaestro-ble/default.nix
+++ b/pkgs/development/python-modules/bluemaestro-ble/default.nix
@@ -13,16 +13,16 @@
 
 buildPythonPackage rec {
   pname = "bluemaestro-ble";
-  version = "0.2.3";
+  version = "0.4.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "bluemaestro-ble";
     tag = "v${version}";
-    hash = "sha256-mJ5JNGN4F9U3WMJQDwiZwuxE0zOirwo1sWF3/bVwXhY=";
+    hash = "sha256-44HUcp8CKQMcaIMKsi3AXdCJlIUGvRrVd2JxGeh1498=";
   };
 
   build-system = [ poetry-core ];
