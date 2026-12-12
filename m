From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xiaomi-ble: 1.25.0 -> 1.26.0
Date: Sat, 12 Dec 2026 10:58:40 +0000
Message-ID: <601244.patch.225207ac5fda@nixpkgs.nixlore.dev>
In-Reply-To: <601244@nixpkgs.nixlore.dev>
References: <601244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601244/commits/225207ac5fda4c710318f80724e1d262fcbcff7d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/xiaomi-ble/compare/v1.25.0...v1.26.0

Changelog: https://github.com/Bluetooth-Devices/xiaomi-ble/releases/tag/v1.26.0
---
 pkgs/development/python-modules/xiaomi-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xiaomi-ble/default.nix b/pkgs/development/python-modules/xiaomi-ble/default.nix
index f880890add0d..fdd0e65a0419 100644
--- a/pkgs/development/python-modules/xiaomi-ble/default.nix
+++ b/pkgs/development/python-modules/xiaomi-ble/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "xiaomi-ble";
-  version = "1.25.0";
+  version = "1.26.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "xiaomi-ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PnyqLv6Gqrztt2lszS4RUleG62Nix8WCL1zPnfwhqIM=";
+    hash = "sha256-k7vF0QAhoupoD1PNjitj/BO1RT5f8N+jVyuhDXTEugY=";
   };
 
   build-system = [ poetry-core ];
