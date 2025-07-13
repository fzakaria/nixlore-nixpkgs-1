From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ale-py: 0.11.1 -> 0.11.2
Date: Sun, 13 Jul 2025 12:14:17 +0000
Message-ID: <424817.patch.e72ba488f1ef@nixpkgs.nixlore.dev>
In-Reply-To: <424817@nixpkgs.nixlore.dev>
References: <424817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424817/commits/e72ba488f1ef68e34e0ed59663a29c6d6a1f72c3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Farama-Foundation/Arcade-Learning-Environment/compare/refs/tags/v0.11.1...refs/tags/v0.11.2

Changelog: https://github.com/Farama-Foundation/Arcade-Learning-Environment/releases/tag/v0.11.2
---
 pkgs/development/python-modules/ale-py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ale-py/default.nix b/pkgs/development/python-modules/ale-py/default.nix
index 7c9d147d03ea..6977ece2f648 100644
--- a/pkgs/development/python-modules/ale-py/default.nix
+++ b/pkgs/development/python-modules/ale-py/default.nix
@@ -34,14 +34,14 @@
 
 buildPythonPackage rec {
   pname = "ale-py";
-  version = "0.11.1";
+  version = "0.11.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Farama-Foundation";
     repo = "Arcade-Learning-Environment";
     tag = "v${version}";
-    hash = "sha256-VrPc3i1VYuThKdQn/wimNzMHNmPIAdTxbh2tuJb4YJY=";
+    hash = "sha256-4IkjW8HX21uBEHFtb3qETxco6FfDMgLbG1BDHWwvn58=";
   };
 
   build-system = [
