From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/40] python312Packages.nbdime: replace `git` with `gitMinimal`
Date: Sat, 04 Jan 2025 16:35:26 +0000
Message-ID: <370895.patch.170c8ab0eb21@nixpkgs.nixlore.dev>
In-Reply-To: <370895@nixpkgs.nixlore.dev>
References: <370895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370895/commits/170c8ab0eb218636495de6f80d139852708d2c61
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbdime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nbdime/default.nix b/pkgs/development/python-modules/nbdime/default.nix
index 7a873014640e..9ccb1a257b88 100644
--- a/pkgs/development/python-modules/nbdime/default.nix
+++ b/pkgs/development/python-modules/nbdime/default.nix
@@ -15,7 +15,7 @@
   jupyter-server,
   jupyter-server-mathjax,
   jinja2,
-  git,
+  gitMinimal,
   pytest-tornado,
   pytestCheckHook,
 }:
@@ -51,7 +51,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    git
+    gitMinimal
     pytest-tornado
     pytestCheckHook
   ];
