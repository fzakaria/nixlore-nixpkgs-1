From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.color-operations: 0.1.6 -> 0.2.0
Date: Thu, 03 Apr 2025 04:26:14 +0000
Message-ID: <395658.patch.8155347b4cbf@nixpkgs.nixlore.dev>
In-Reply-To: <395658@nixpkgs.nixlore.dev>
References: <395658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395658/commits/8155347b4cbf7dc98efbf985017db0b53bac6096
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/color-operations/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/color-operations/default.nix b/pkgs/development/python-modules/color-operations/default.nix
index c664281eba04..3d5252ffc44a 100644
--- a/pkgs/development/python-modules/color-operations/default.nix
+++ b/pkgs/development/python-modules/color-operations/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "color-operations";
-  version = "0.1.6";
+  version = "0.2.0";
   pyproject = true;
   disabled = pythonOlder "3.8";
 
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "vincentsarago";
     repo = "color-operations";
     tag = version;
-    hash = "sha256-hHfcScKYemvPg2V5wn1Wsctjg6vgzljk5sAw+I+kS6w=";
+    hash = "sha256-LUO9PxrXCkFqyguvX4GT6vmlALMyfkDqXeGZAQG76vw=";
   };
 
   build-system = [
