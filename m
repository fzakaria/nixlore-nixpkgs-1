From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/34] python312Packages.gto: remove `disabled` attribute
Date: Tue, 13 May 2025 06:13:48 +0000
Message-ID: <406679.patch.9e053c2d5db1@nixpkgs.nixlore.dev>
In-Reply-To: <406679@nixpkgs.nixlore.dev>
References: <406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406679/commits/9e053c2d5db1b54b02839dd49ba1bbeea7a48443
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gto/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/gto/default.nix b/pkgs/development/python-modules/gto/default.nix
index 760307b92a65..5015d2722ad6 100644
--- a/pkgs/development/python-modules/gto/default.nix
+++ b/pkgs/development/python-modules/gto/default.nix
@@ -14,7 +14,6 @@
   gitMinimal,
   gitSetupHook,
   writableTmpDirAsHomeHook,
-  pythonOlder,
   rich,
   ruamel-yaml,
   scmrepo,
@@ -30,8 +29,6 @@ buildPythonPackage rec {
   version = "1.7.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "iterative";
     repo = "gto";
