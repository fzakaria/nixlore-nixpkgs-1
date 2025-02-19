From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/27] python3Packages.python-constraint: remove dontUseSetuptoolsCheck specification
Date: Wed, 19 Feb 2025 21:59:01 +0000
Message-ID: <383487.patch.697aff19cc69@nixpkgs.nixlore.dev>
In-Reply-To: <383487@nixpkgs.nixlore.dev>
References: <383487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383487/commits/697aff19cc694400d363add805bd8d49ad154f3e
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptooolsCheckHooks has been removed.
---
 pkgs/development/python-modules/python-constraint/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-constraint/default.nix b/pkgs/development/python-modules/python-constraint/default.nix
index 2a9dfd05a459..ae00c34c3354 100644
--- a/pkgs/development/python-modules/python-constraint/default.nix
+++ b/pkgs/development/python-modules/python-constraint/default.nix
@@ -19,7 +19,6 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
-  dontUseSetuptoolsCheck = true;
 
   meta = with lib; {
     description = "Constraint Solving Problem resolver for Python";
