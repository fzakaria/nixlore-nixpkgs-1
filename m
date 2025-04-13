From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.flowmc: 0.4.2 -> 0.4.3
Date: Sun, 13 Apr 2025 17:24:11 +0000
Message-ID: <398409.patch.a2e31f82ecbb@nixpkgs.nixlore.dev>
In-Reply-To: <398409@nixpkgs.nixlore.dev>
References: <398409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398409/commits/a2e31f82ecbb2e39fc026d382cd13104091e3845
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kazewong/flowMC/compare/refs/tags/flowMC-0.4.2...flowMC-0.4.3

Changelog: https://github.com/kazewong/flowMC/releases/tag/flowMC-0.4.3
---
 pkgs/development/python-modules/flowmc/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/flowmc/default.nix b/pkgs/development/python-modules/flowmc/default.nix
index 553f482162af..19b72b1f9ebd 100644
--- a/pkgs/development/python-modules/flowmc/default.nix
+++ b/pkgs/development/python-modules/flowmc/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "flowmc";
-  version = "0.4.2";
+  version = "0.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kazewong";
     repo = "flowMC";
     tag = "flowMC-${version}";
-    hash = "sha256-Qsh5nvLdJeIx3EHACdhRE4GDdI31MHYvUDHephMs+2Y=";
+    hash = "sha256-M0FrIe7q0YI6f+IwQeMsZKahw9wcQd42hf/dmXJp2Fk=";
   };
 
   build-system = [ hatchling ];
@@ -48,7 +48,6 @@ buildPythonPackage rec {
 
   dependencies = [
     chex
-    coveralls
     equinox
     jax
     jaxtyping
