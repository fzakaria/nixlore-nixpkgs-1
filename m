From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hyppo: fix tests
Date: Thu, 31 Oct 2024 18:29:28 +0000
Message-ID: <352686.patch.d76b5db12ea5@nixpkgs.nixlore.dev>
In-Reply-To: <352686@nixpkgs.nixlore.dev>
References: <352686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352686/commits/d76b5db12ea557f9ddd12fcf5e419c1d0cccad07
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hyppo/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/hyppo/default.nix b/pkgs/development/python-modules/hyppo/default.nix
index 58415779bcf7..4af58678137e 100644
--- a/pkgs/development/python-modules/hyppo/default.nix
+++ b/pkgs/development/python-modules/hyppo/default.nix
@@ -6,6 +6,7 @@
   setuptools,
   pytestCheckHook,
   autograd,
+  future,
   numba,
   numpy,
   scikit-learn,
@@ -38,6 +39,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     autograd
+    future
     numba
     numpy
     scikit-learn
