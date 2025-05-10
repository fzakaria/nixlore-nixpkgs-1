From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tcxparser: 2.4.0 -> 2.4.0-r1
Date: Sat, 10 May 2025 17:18:22 +0000
Message-ID: <405949.patch.8d565d83f970@nixpkgs.nixlore.dev>
In-Reply-To: <405949@nixpkgs.nixlore.dev>
References: <405949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405949/commits/8d565d83f970c0c11e3cefc4178561013699c6b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tcxparser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tcxparser/default.nix b/pkgs/development/python-modules/tcxparser/default.nix
index 5c06e2f83bf0..97b1e8d97c79 100644
--- a/pkgs/development/python-modules/tcxparser/default.nix
+++ b/pkgs/development/python-modules/tcxparser/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "tcxparser";
-  version = "2.4.0";
+  version = "2.4.0-r1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "vkurup";
     repo = "python-tcxparser";
     tag = version;
-    hash = "sha256-YZgzvwRy47MOTClAeJhzD6kZhGgCeVSGko6LgR/Uy0o=";
+    hash = "sha256-lQczTuxmxu4nCPJsgblrW2RXST7kvhtPnscemwXCx0Y=";
   };
 
   build-system = [
