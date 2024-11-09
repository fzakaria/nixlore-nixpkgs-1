From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.magic-wormhole-transit-relay: 0.3.1 -> 0.4.0
Date: Sat, 09 Nov 2024 09:26:35 +0000
Message-ID: <354726.patch.8b4272426c92@nixpkgs.nixlore.dev>
In-Reply-To: <354726@nixpkgs.nixlore.dev>
References: <354726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354726/commits/8b4272426c920706ddbc082a5ee854b11b232d7b
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/magic-wormhole/magic-wormhole-transit-relay/compare/refs/tags/0.3.1...refs/tags/0.4.0
https://github.com/magic-wormhole/magic-wormhole-transit-relay/blob/0.4.0/NEWS.md
---
 .../python-modules/magic-wormhole-transit-relay/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/magic-wormhole-transit-relay/default.nix b/pkgs/development/python-modules/magic-wormhole-transit-relay/default.nix
index 89366bc43f1d..761e7deff0e9 100644
--- a/pkgs/development/python-modules/magic-wormhole-transit-relay/default.nix
+++ b/pkgs/development/python-modules/magic-wormhole-transit-relay/default.nix
@@ -4,7 +4,6 @@
   fetchPypi,
   setuptools,
   autobahn,
-  mock,
   twisted,
   python,
   pytestCheckHook,
@@ -12,12 +11,12 @@
 
 buildPythonPackage rec {
   pname = "magic-wormhole-transit-relay";
-  version = "0.3.1";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-LvLvvk008OYkhw+EIln9czuncVLtMQr0NJd0piiEkA4=";
+    hash = "sha256-kS2DXaIbESZsdxEdybXlgAJj/AuY8KF5liJn30GBnow=";
   };
 
   postPatch = ''
@@ -39,7 +38,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-    mock
     twisted
   ];
 
