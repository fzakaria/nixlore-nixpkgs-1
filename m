From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.wrapt: 1.14.1 -> 1.15.0
Date: Sun, 05 Nov 2023 09:54:53 +0000
Message-ID: <265607.patch.15e429b97b90@nixpkgs.nixlore.dev>
In-Reply-To: <265607@nixpkgs.nixlore.dev>
References: <265607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265607/commits/15e429b97b9083a68331d4163d9079714e951fb3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/GrahamDumpleton/wrapt/compare/1.14.1...1.15.0
---
 pkgs/development/python-modules/wrapt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wrapt/default.nix b/pkgs/development/python-modules/wrapt/default.nix
index 268f2775d5cf..ee28a05e2af4 100644
--- a/pkgs/development/python-modules/wrapt/default.nix
+++ b/pkgs/development/python-modules/wrapt/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "wrapt";
-  version = "1.14.1";
+  version = "1.15.0";
   outputs = [ "out" "doc" ];
   format = "setuptools";
 
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "GrahamDumpleton";
     repo = pname;
     rev = version;
-    hash = "sha256-nXwDuNo4yZxgjnkus9bVwIZltPaSH93D+PcZMGT2nGM=";
+    hash = "sha256-1hEhVoW3Bp5lD6+8m0Q9OhT8IPnlYWXp+zYDVNm+oao=";
   };
 
   nativeCheckInputs = [
