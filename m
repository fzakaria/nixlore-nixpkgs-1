From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.nitrokey: 0.2.2 -> 0.2.3
Date: Mon, 11 Nov 2024 22:29:52 +0000
Message-ID: <355292.patch.835a135705ac@nixpkgs.nixlore.dev>
In-Reply-To: <355292@nixpkgs.nixlore.dev>
References: <355292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355292/commits/835a135705ac69cb2182ecefaf02f673edef12a0
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Nitrokey/nitrokey-sdk-py/releases/tag/v0.2.3
---
 pkgs/development/python-modules/nitrokey/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/nitrokey/default.nix b/pkgs/development/python-modules/nitrokey/default.nix
index b39d6d344061..b6426fe8b1ec 100644
--- a/pkgs/development/python-modules/nitrokey/default.nix
+++ b/pkgs/development/python-modules/nitrokey/default.nix
@@ -13,17 +13,16 @@
   semver,
   crcmod,
   hidapi,
-  ecdsa,
 }:
 
 buildPythonPackage rec {
   pname = "nitrokey";
-  version = "0.2.2";
+  version = "0.2.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-tG6+diyrauJEzpPG33+S5o1ik3n44/443szR7vXH4gE=";
+    hash = "sha256-8Ig2LI7waU/IbUwApyFI2TwtarT5bYolgeq14SgmbEo=";
   };
 
   disabled = pythonOlder "3.9";
@@ -38,7 +37,6 @@ buildPythonPackage rec {
     crcmod
     cryptography
     hidapi
-    ecdsa
     protobuf5
     pyserial
   ];
