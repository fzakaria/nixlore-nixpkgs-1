From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zha: 0.0.57 -> 0.0.58
Date: Sat, 10 May 2025 15:55:33 +0000
Message-ID: <405928.patch.cd3e55aa6f7c@nixpkgs.nixlore.dev>
In-Reply-To: <405928@nixpkgs.nixlore.dev>
References: <405928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405928/commits/cd3e55aa6f7c78b35ddb0b3208ed58a13d2ab87e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zha/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/zha/default.nix b/pkgs/development/python-modules/zha/default.nix
index ff44dfeb74e3..7779d3dff334 100644
--- a/pkgs/development/python-modules/zha/default.nix
+++ b/pkgs/development/python-modules/zha/default.nix
@@ -27,7 +27,7 @@
 
 buildPythonPackage rec {
   pname = "zha";
-  version = "0.0.57";
+  version = "0.0.58";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -36,7 +36,7 @@ buildPythonPackage rec {
     owner = "zigpy";
     repo = "zha";
     tag = version;
-    hash = "sha256-eaOVQQ5GbWjJuK+30r3bcBMAFdVY9K9bwn+rd/qQ+Ow=";
+    hash = "sha256-SVEFgaSQ3ygrVRdg9idL9WH+dub8Tc13kya1adM6Tio=";
   };
 
   postPatch = ''
@@ -108,7 +108,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Zigbee Home Automation";
     homepage = "https://github.com/zigpy/zha";
-    changelog = "https://github.com/zigpy/zha/releases/tag/${version}";
+    changelog = "https://github.com/zigpy/zha/releases/tag/${src.tag}";
     license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
   };
