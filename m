From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] stdenv: alphabetize list-of-shame
Date: Tue, 23 Jan 2024 19:48:59 +0000
Message-ID: <283295.patch.dfe10b22696c@nixpkgs.nixlore.dev>
In-Reply-To: <283295@nixpkgs.nixlore.dev>
References: <283295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283295/commits/dfe10b22696c155fb589bdbdb07dc20c1d62c9a8
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 3f7760a51a0c..453b395e02a9 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -11,23 +11,23 @@ let
         (name: { inherit name; value = true; })
         [
           # shame on you, python
-          "wrap-python-hook"
-          "python-imports-check-hook.sh"
-          "python-namespaces-hook.sh"
-          "wrap-python-hook"
+          "pypa-build-hook.sh"
+          "pypa-install-hook"
           "pytest-check-hook"
-          "python-remove-tests-dir-hook"
           "python-catch-conflicts-hook"
-          "python-remove-bin-bytecode-hook"
+          "python-imports-check-hook.sh"
+          "python-namespaces-hook.sh"
           "python-output-dist-hook"
+          "python-remove-bin-bytecode-hook"
+          "python-remove-tests-dir-hook"
           "python-remove-tests-dir-hook"
-          "wrap-python-hook"
-          "setuptools-setup-hook"
-          "pypa-build-hook.sh"
-          "pypa-install-hook"
           "python3-3.11.5-env"
           "setuptools-check-hook"
+          "setuptools-setup-hook"
           "unittest-check-hook"
+          "wrap-python-hook"
+          "wrap-python-hook"
+          "wrap-python-hook"
 
           # shame on you, llvm!
           "llvm"
