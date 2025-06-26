From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.systembridgeconnector: 4.1.5 -> 4.1.6
Date: Thu, 26 Jun 2025 04:08:49 +0000
Message-ID: <420110.patch.5833191e6268@nixpkgs.nixlore.dev>
In-Reply-To: <420110@nixpkgs.nixlore.dev>
References: <420110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420110/commits/5833191e626835b14fa53d5ce643c23dda61d88c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/systembridgeconnector/default.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/systembridgeconnector/default.nix b/pkgs/development/python-modules/systembridgeconnector/default.nix
index f5254d90c75d..c2fa67a45b85 100644
--- a/pkgs/development/python-modules/systembridgeconnector/default.nix
+++ b/pkgs/development/python-modules/systembridgeconnector/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "systembridgeconnector";
-  version = "4.1.5";
+  version = "4.1.6";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "timmo001";
     repo = "system-bridge-connector";
     tag = version;
-    hash = "sha256-AzAN7reBAI4atEFutgFrdQHFy/Qc90PQxwSaHaftn5Q=";
+    hash = "sha256-E04ETXfrh+1OY8WsNNJEeYlnqQcHWR3CX/E7SOd7/24=";
   };
 
   postPatch = ''
@@ -67,7 +67,7 @@ buildPythonPackage rec {
   pytestFlagsArray = [ "--snapshot-warn-unused" ];
 
   meta = {
-    changelog = "https://github.com/timmo001/system-bridge-connector/releases/tag/${version}";
+    changelog = "https://github.com/timmo001/system-bridge-connector/releases/tag/${src.tag}";
     description = "This is the connector package for the System Bridge project";
     homepage = "https://github.com/timmo001/system-bridge-connector";
     license = lib.licenses.asl20;
