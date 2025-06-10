From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.magicgui: 0.10.0 -> 0.10.1
Date: Tue, 10 Jun 2025 18:15:51 +0000
Message-ID: <415645.patch.775af4dea008@nixpkgs.nixlore.dev>
In-Reply-To: <415645@nixpkgs.nixlore.dev>
References: <415645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415645/commits/775af4dea00800b263fcef844185c335ef000625
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/magicgui/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/magicgui/default.nix b/pkgs/development/python-modules/magicgui/default.nix
index 7ebf7e79280e..ee84f8d39bb1 100644
--- a/pkgs/development/python-modules/magicgui/default.nix
+++ b/pkgs/development/python-modules/magicgui/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "magicgui";
-  version = "0.10.0";
+  version = "0.10.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "pyapp-kit";
     repo = "magicgui";
     tag = "v${version}";
-    hash = "sha256-taPnP9uB1y9hNqG/3MF3ZTc0q94+8WUx4E6+TQsJnIU=";
+    hash = "sha256-jpM5OpQ10cF+HBhAI9cI/gXdHMzYsgY9vtpfNq+5fIw=";
   };
 
   build-system = [
@@ -51,8 +51,8 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Build GUIs from python functions, using magic.  (napari/magicgui)";
-    homepage = "https://github.com/napari/magicgui";
-    changelog = "https://github.com/pyapp-kit/magicgui/blob/v${version}/CHANGELOG.md";
+    homepage = "https://github.com/pyapp-kit/magicgui";
+    changelog = "https://github.com/pyapp-kit/magicgui/blob/${src.tag}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ SomeoneSerge ];
   };
