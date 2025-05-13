From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/34] python312Packages.commitizen: remove `disabled` attribute
Date: Tue, 13 May 2025 06:13:44 +0000
Message-ID: <406679.patch.c80aef401684@nixpkgs.nixlore.dev>
In-Reply-To: <406679@nixpkgs.nixlore.dev>
References: <406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406679/commits/c80aef401684713ba9f034ece4eb8ce53e814bad
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/commitizen/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/commitizen/default.nix b/pkgs/development/python-modules/commitizen/default.nix
index 54d88da1b4ba..5c2530623426 100644
--- a/pkgs/development/python-modules/commitizen/default.nix
+++ b/pkgs/development/python-modules/commitizen/default.nix
@@ -3,7 +3,6 @@
   commitizen,
   fetchFromGitHub,
   buildPythonPackage,
-  pythonOlder,
   stdenv,
   installShellFiles,
   poetry-core,
@@ -36,8 +35,6 @@ buildPythonPackage rec {
   version = "4.7.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "commitizen-tools";
     repo = "commitizen";
