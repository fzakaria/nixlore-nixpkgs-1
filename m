From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] python312Packages.magic-wormhole-transit-relay: 0.3.1 -> 0.4.0
Date: Thu, 03 Oct 2024 01:21:41 +0000
Message-ID: <346040.patch.e00ef27dc00c@nixpkgs.nixlore.dev>
In-Reply-To: <346040@nixpkgs.nixlore.dev>
References: <346040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346040/commits/e00ef27dc00c3c7755c16c17828852ad649efbd9
X-GitHub-Login: vandrw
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
 
