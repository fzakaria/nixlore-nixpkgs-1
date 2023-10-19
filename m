From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] stdenv: alphabetize list-of-shame
Date: Thu, 19 Oct 2023 18:30:44 +0000
Message-ID: <262123.patch.e178e102cee7@nixpkgs.nixlore.dev>
In-Reply-To: <262123@nixpkgs.nixlore.dev>
References: <262123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262123/commits/e178e102cee7ee5c7e02f4ae6032d8243fbe6979
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index bb3c09b5805a..0426e4736269 100644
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
