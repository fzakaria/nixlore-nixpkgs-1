From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/22] python313Packages.atopile: 0.10.23 -> 0.11.2
Date: Wed, 26 Mar 2025 01:31:37 +0000
Message-ID: <393261.patch.3cf87d340b6a@nixpkgs.nixlore.dev>
In-Reply-To: <393261@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261/commits/3cf87d340b6acad629aeb5302f175e1ff6e347b5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/atopile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
index 080d1bb8aa90..d23011337da9 100644
--- a/pkgs/development/python-modules/atopile/default.nix
+++ b/pkgs/development/python-modules/atopile/default.nix
@@ -57,7 +57,7 @@
 
 buildPythonPackage rec {
   pname = "atopile";
-  version = "0.10.23";
+  version = "0.11.2";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -66,7 +66,7 @@ buildPythonPackage rec {
     owner = "atopile";
     repo = "atopile";
     tag = "v${version}";
-    hash = "sha256-dwlST3Cf4SLSYvuaPBbpkwHG0c57NZ+9tIWXcXsI1wQ=";
+    hash = "sha256-JczlQulHlViV9pg0uPXd9Boagp74VBdZ1UMDXh2c3DA=";
   };
 
   build-system = [
