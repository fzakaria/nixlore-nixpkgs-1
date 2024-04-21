From: "annalee" <167609412+ghostofannalee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python311Packages.sqlgot: 21.1.1 -> 23.11.2
Date: Sun, 21 Apr 2024 17:12:15 +0000
Message-ID: <305795.patch.f0f8537a937e@nixpkgs.nixlore.dev>
In-Reply-To: <305795@nixpkgs.nixlore.dev>
References: <305795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305795/commits/f0f8537a937e3c90a678c105cf3c5cda2d7b706b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tobymao/sqlglot/releases/tag/v23.11.2
https://github.com/tobymao/sqlglot/compare/v21.1.1...v23.11.2
---
 pkgs/development/python-modules/sqlglot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlglot/default.nix b/pkgs/development/python-modules/sqlglot/default.nix
index 7eb9ee70eca9..c2cf0162b920 100644
--- a/pkgs/development/python-modules/sqlglot/default.nix
+++ b/pkgs/development/python-modules/sqlglot/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "sqlglot";
-  version = "21.1.1";
+  version = "23.11.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     repo = "sqlglot";
     owner = "tobymao";
     rev = "refs/tags/v${version}";
-    hash = "sha256-xMKDkhotVBkLzn+f9RMGCPfWTF4Rz9a193nSJv5z+iA=";
+    hash = "sha256-A0Hj2uLdJXxMF/4VH16OxJzK0JuMBxT46g7PkiQWdpk=";
   };
 
   nativeBuildInputs = [
