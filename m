From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.fontawesomefree: 6.5.1 -> 6.6.0
Date: Thu, 18 Jul 2024 08:10:57 +0000
Message-ID: <328116.patch.c1bddc66a48b@nixpkgs.nixlore.dev>
In-Reply-To: <328116@nixpkgs.nixlore.dev>
References: <328116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328116/commits/c1bddc66a48b19d0f2ac28900d6327957f6a7a12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fontawesomefree/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fontawesomefree/default.nix b/pkgs/development/python-modules/fontawesomefree/default.nix
index 0c3e0123befd..ebdf6c247cfc 100644
--- a/pkgs/development/python-modules/fontawesomefree/default.nix
+++ b/pkgs/development/python-modules/fontawesomefree/default.nix
@@ -6,7 +6,7 @@
 
 buildPythonPackage rec {
   pname = "fontawesomefree";
-  version = "6.5.1";
+  version = "6.6.0";
   format = "wheel";
 
   # they only provide a wheel
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     inherit pname version format;
     dist = "py3";
     python = "py3";
-    hash = "sha256-jexKLuN7+OUzeeu/DTjO/sTgbHySJ/Wa8527exYygXs=";
+    hash = "sha256-WZtXRDHJvZLtX8BU0QRaB8QjNdo2wXiE8rk0dV7vkIk=";
   };
 
   pythonImportsCheck = [ "fontawesomefree" ];
