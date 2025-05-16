From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.can-isotp: 2.0.6 -> 2.0.7
Date: Fri, 16 May 2025 05:58:35 +0000
Message-ID: <407536.patch.d0e170c2d998@nixpkgs.nixlore.dev>
In-Reply-To: <407536@nixpkgs.nixlore.dev>
References: <407536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407536/commits/d0e170c2d99874fb08e3cbf629003564f0967df3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/can-isotp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/can-isotp/default.nix b/pkgs/development/python-modules/can-isotp/default.nix
index 1ccbdc736416..8394559f72c4 100644
--- a/pkgs/development/python-modules/can-isotp/default.nix
+++ b/pkgs/development/python-modules/can-isotp/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "can-isotp";
-  version = "2.0.6";
+  version = "2.0.7";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "pylessard";
     repo = "python-can-isotp";
     tag = "v${version}";
-    hash = "sha256-wfZMVfLBdYkFbb0DiDWmGaraykJ/QL64Zkl2/nBu4lY=";
+    hash = "sha256-Gts6eeeto++DKnkojFvCwyPVPRSq2OcTA0jAYrPAWJI=";
   };
 
   build-system = [ setuptools ];
@@ -42,7 +42,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python package that provides support for ISO-TP (ISO-15765) protocol";
     homepage = "https://github.com/pylessard/python-can-isotp";
-    changelog = "https://github.com/pylessard/python-can-isotp/releases/tag/v${version}";
+    changelog = "https://github.com/pylessard/python-can-isotp/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [
       jacobkoziej
