From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.async-modbus: 0.2.1 -> 0.2.2
Date: Wed, 18 Dec 2024 14:59:33 +0000
Message-ID: <366187.patch.73a00c26dd1e@nixpkgs.nixlore.dev>
In-Reply-To: <366187@nixpkgs.nixlore.dev>
References: <366187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366187/commits/73a00c26dd1e438d8a4831e201ea1169b1062823
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tiagocoutinho/async_modbus/compare/refs/tags/v0.2.1...v0.2.2
---
 pkgs/development/python-modules/async-modbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/async-modbus/default.nix b/pkgs/development/python-modules/async-modbus/default.nix
index 24a4b3c30eef..5aa004243403 100644
--- a/pkgs/development/python-modules/async-modbus/default.nix
+++ b/pkgs/development/python-modules/async-modbus/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "async-modbus";
-  version = "0.2.1";
+  version = "0.2.2";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "tiagocoutinho";
     repo = "async_modbus";
     rev = "refs/tags/v${version}";
-    hash = "sha256-OTt/rUa3KLVSFOIUyMNHnqHvPtISxTposNFAgoixRfk=";
+    hash = "sha256-xms2OfX5bHPXswwhLhyh6HFsm1YqDwKclUirxrgL4i0=";
   };
 
   patches = [
