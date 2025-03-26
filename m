From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/22] python313Packages.atopile: 0.9.0 -> 0.9.6
Date: Wed, 26 Mar 2025 01:31:31 +0000
Message-ID: <393261.patch.ed2a0f86a053@nixpkgs.nixlore.dev>
In-Reply-To: <393261@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261/commits/ed2a0f86a05366880d7603243e497b2362a6db70
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/atopile/atopile/releases/tag/v0.9.1
https://github.com/atopile/atopile/releases/tag/v0.9.2
https://github.com/atopile/atopile/releases/tag/v0.9.3
https://github.com/atopile/atopile/releases/tag/v0.9.4
https://github.com/atopile/atopile/releases/tag/v0.9.5
https://github.com/atopile/atopile/releases/tag/v0.9.6
---
 pkgs/development/python-modules/atopile/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
index 59e149098751..d1d1c4e12429 100644
--- a/pkgs/development/python-modules/atopile/default.nix
+++ b/pkgs/development/python-modules/atopile/default.nix
@@ -55,7 +55,7 @@
 
 buildPythonPackage rec {
   pname = "atopile";
-  version = "0.9.0";
+  version = "0.9.6";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -64,7 +64,7 @@ buildPythonPackage rec {
     owner = "atopile";
     repo = "atopile";
     tag = "v${version}";
-    hash = "sha256-kmoOP9Dp3wBiabq022uKnN/UtpBfH6oSUOd0HC2f0I0=";
+    hash = "sha256-U+Hw+Dl+47RVl9U6dVZIBo0F7Y7b64P/iyNCDhQoJXU=";
   };
 
   build-system = [
@@ -117,12 +117,7 @@ buildPythonPackage rec {
     zstd
   ];
 
-  pythonRelaxDeps = [
-    "black"
-    "rich"
-    "psutil"
-    "zstd"
-  ];
+  pythonRelaxDeps = [ "zstd" ];
 
   postPatch = ''
     substituteInPlace src/atopile/telemetry.py \
