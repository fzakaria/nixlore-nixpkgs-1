From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.inventree: fix pythonImportsCheck attribute
Date: Fri, 11 Dec 2026 22:40:05 +0000
Message-ID: <601066.patch.9191e6af43bc@nixpkgs.nixlore.dev>
In-Reply-To: <601066@nixpkgs.nixlore.dev>
References: <601066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601066/commits/9191e6af43bca0033a88758ef84a08749909519e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/inventree/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/inventree/default.nix b/pkgs/development/python-modules/inventree/default.nix
index 6a74998ea5a9..c95ce08a06d2 100644
--- a/pkgs/development/python-modules/inventree/default.nix
+++ b/pkgs/development/python-modules/inventree/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
-  pytestImportsCheck = [ "inventree" ];
+  pythonImportsCheck = [ "inventree" ];
 
   disabledTests = [
     # Disable tests requiring dev server
