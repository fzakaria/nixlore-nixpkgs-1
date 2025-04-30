From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.tcxparser: 2.4.0 -> 2.4.0-r1
Date: Wed, 30 Apr 2025 05:36:01 +0000
Message-ID: <402974.patch.721979bae71c@nixpkgs.nixlore.dev>
In-Reply-To: <402974@nixpkgs.nixlore.dev>
References: <402974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402974/commits/721979bae71cc61ed67b346af76fabbba9935be8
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
