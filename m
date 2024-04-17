From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.habluetooth: 2.6.0 -> 3.0.1
Date: Wed, 17 Apr 2024 09:11:24 +0000
Message-ID: <304754.patch.0d61963e80c1@nixpkgs.nixlore.dev>
In-Reply-To: <304754@nixpkgs.nixlore.dev>
References: <304754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304754/commits/0d61963e80c13c7d514ccfc228f7980a9f89a546
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/habluetooth/compare/refs/tags/v2.6.0...v3.0.1

Changelog: https://github.com/Bluetooth-Devices/habluetooth/blob/v3.0.1/CHANGELOG.md
---
 pkgs/development/python-modules/habluetooth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/habluetooth/default.nix b/pkgs/development/python-modules/habluetooth/default.nix
index 4f5452f17fda..ad6f667c7abc 100644
--- a/pkgs/development/python-modules/habluetooth/default.nix
+++ b/pkgs/development/python-modules/habluetooth/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "habluetooth";
-  version = "2.6.0";
+  version = "3.0.1";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "Bluetooth-Devices";
     repo = "habluetooth";
     rev = "refs/tags/v${version}";
-    hash = "sha256-9Ccy21iIq3CfqModrU4lM914fWuOpfdpndfNOzXaEJY=";
+    hash = "sha256-E3H4sP8/P/KKhY9XfXOFFtsQQCVQiV2LO8JjZsnqHeQ=";
   };
 
   postPatch = ''
