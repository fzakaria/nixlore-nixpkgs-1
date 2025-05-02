From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.fireworks-ai: 0.15.12 -> 0.15.13
Date: Fri, 02 May 2025 12:46:33 +0000
Message-ID: <403615.patch.c27f3bc1a625@nixpkgs.nixlore.dev>
In-Reply-To: <403615@nixpkgs.nixlore.dev>
References: <403615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403615/commits/c27f3bc1a625b4b30cd2930e5d731be8a13768d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fireworks-ai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fireworks-ai/default.nix b/pkgs/development/python-modules/fireworks-ai/default.nix
index cea3bd3ef9b9..acdbd3815c56 100644
--- a/pkgs/development/python-modules/fireworks-ai/default.nix
+++ b/pkgs/development/python-modules/fireworks-ai/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "fireworks-ai";
-  version = "0.15.12";
+  version = "0.15.13";
   pyproject = true;
 
   # no source available
   src = fetchPypi {
     pname = "fireworks_ai";
     inherit version;
-    hash = "sha256-I4ClPZIkTGCP05j42XuXOA2Jnz/3EAkfS1CRe3URnsI=";
+    hash = "sha256-ZZSF4R1HOYpNmKnL2OPWoUwdSJJ2j2e3+hzW0QH55io=";
   };
 
   build-system = [
