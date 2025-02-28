From: "cor" <cor@pruijs.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Package.grep-ast: 0.4.1 -> 0.6.1
Date: Fri, 28 Feb 2025 13:08:07 +0000
Message-ID: <385795.patch.c1a9ccb9d37f@nixpkgs.nixlore.dev>
In-Reply-To: <385795@nixpkgs.nixlore.dev>
References: <385795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385795/commits/c1a9ccb9d37f74f71b2882a72c5e90a67bbae152
X-GitHub-Login: cor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grep-ast/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grep-ast/default.nix b/pkgs/development/python-modules/grep-ast/default.nix
index 3e66ef4c3115..a65f82e2f784 100644
--- a/pkgs/development/python-modules/grep-ast/default.nix
+++ b/pkgs/development/python-modules/grep-ast/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "grep-ast";
-  version = "0.4.1";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "grep_ast";
-    hash = "sha256-9wl+zyNDfAS8TtcISFsNQYlMGpxKmUEVlUK4xnxJpWM=";
+    hash = "sha256-uQRYCpkUl6/UE1xRohfQAbJwhjI7x1KWc6HdQAPuJNA=";
   };
 
   build-system = [ setuptools ];
