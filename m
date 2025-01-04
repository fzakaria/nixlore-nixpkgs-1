From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/40] nbstripout: replace `git` with `gitMinimal`
Date: Sat, 04 Jan 2025 16:35:16 +0000
Message-ID: <370895.patch.a9115b3a83c9@nixpkgs.nixlore.dev>
In-Reply-To: <370895@nixpkgs.nixlore.dev>
References: <370895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370895/commits/a9115b3a83c938d794c5fda17e4ea05c9386fb57
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/nbstripout/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/nbstripout/default.nix b/pkgs/applications/version-management/nbstripout/default.nix
index 9c0465c46a03..6ce5b2919bb4 100644
--- a/pkgs/applications/version-management/nbstripout/default.nix
+++ b/pkgs/applications/version-management/nbstripout/default.nix
@@ -3,7 +3,7 @@
   python3,
   fetchPypi,
   coreutils,
-  git,
+  gitMinimal,
   mercurial,
 }:
 
@@ -29,7 +29,7 @@ python3.pkgs.buildPythonApplication rec {
   nativeCheckInputs =
     [
       coreutils
-      git
+      gitMinimal
       mercurial
     ]
     ++ (with python3.pkgs; [
