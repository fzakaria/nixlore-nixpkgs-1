From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/61] python313Packages.securetar: 2025.1.4 -> 2025.2.1
Date: Sun, 02 Mar 2025 20:04:05 +0000
Message-ID: <386461.patch.44c787a4ec6b@nixpkgs.nixlore.dev>
In-Reply-To: <386461@nixpkgs.nixlore.dev>
References: <386461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386461/commits/44c787a4ec6b272b2a7a5bf1eb810c4a9b68e0ac
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pvizeli/securetar/compare/refs/tags/2025.1.4...2025.2.1

Changelog: https://github.com/pvizeli/securetar/releases/tag/2025.2.0
           https://github.com/pvizeli/securetar/releases/tag/2025.2.1
---
 pkgs/development/python-modules/securetar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/securetar/default.nix b/pkgs/development/python-modules/securetar/default.nix
index 215e89a15ca5..7c38302a6e81 100644
--- a/pkgs/development/python-modules/securetar/default.nix
+++ b/pkgs/development/python-modules/securetar/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "securetar";
-  version = "2025.1.4";
+  version = "2025.2.1";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "pvizeli";
     repo = "securetar";
     tag = version;
-    hash = "sha256-vI9u8CUf9rdJwx+Q3ypO9XS/jfRxZV5EOjvKSmQSNa0=";
+    hash = "sha256-uVzyVgS8bWxS7jhwVyv7wTNF8REW+dJIhkRaS/8/FmY=";
   };
 
   build-system = [ setuptools ];
