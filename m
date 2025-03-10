From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.simplesqlite: 1.5.3 -> 1.5.4
Date: Mon, 10 Mar 2025 12:17:01 +0000
Message-ID: <388673.patch.21da74e8f9a2@nixpkgs.nixlore.dev>
In-Reply-To: <388673@nixpkgs.nixlore.dev>
References: <388673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388673/commits/21da74e8f9a2413728086acb90bece5429227d58
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/simplesqlite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/simplesqlite/default.nix b/pkgs/development/python-modules/simplesqlite/default.nix
index 7272c8866184..48ba62e46612 100644
--- a/pkgs/development/python-modules/simplesqlite/default.nix
+++ b/pkgs/development/python-modules/simplesqlite/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "SimpleSQLite";
-  version = "1.5.3";
+  version = "1.5.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "thombashi";
     repo = "SimpleSQLite";
     tag = "v${version}";
-    hash = "sha256-jwty2c8xelLU/m73aodHBj9V9jSw6jjJI7HIzqDTy3A=";
+    hash = "sha256-PObyZmmECxp6keRymYFGi4Uf07yNHu6rUIqSrRx2bPE=";
   };
 
   nativeBuildInputs = [ setuptools ];
