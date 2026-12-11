From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] inventree-part-import: fix pythonImportsCheck attribute
Date: Fri, 11 Dec 2026 22:40:06 +0000
Message-ID: <601066.patch.266b35f0dfd9@nixpkgs.nixlore.dev>
In-Reply-To: <601066@nixpkgs.nixlore.dev>
References: <601066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601066/commits/266b35f0dfd9032b47be7c8cefcaea04a8cb709a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inventree-part-import/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/inventree-part-import/package.nix b/pkgs/by-name/in/inventree-part-import/package.nix
index b91b5c7fe2f5..d6b0a23b8b33 100644
--- a/pkgs/by-name/in/inventree-part-import/package.nix
+++ b/pkgs/by-name/in/inventree-part-import/package.nix
@@ -47,7 +47,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     thefuzz
   ];
 
-  pytestImportsCheck = [ "inventree_part_import" ];
+  pythonImportsCheck = [ "inventree_part_import" ];
 
   nativeCheckInputs = [
     versionCheckHook
