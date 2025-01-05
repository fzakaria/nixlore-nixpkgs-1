From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.simplesqlite: 1.5.2 -> 1.5.3
Date: Sun, 05 Jan 2025 03:44:34 +0000
Message-ID: <371052.patch.e4fe2484b31f@nixpkgs.nixlore.dev>
In-Reply-To: <371052@nixpkgs.nixlore.dev>
References: <371052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371052/commits/e4fe2484b31fb29b0ef6d8bfe2f45e0f490bd368
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/simplesqlite/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/simplesqlite/default.nix b/pkgs/development/python-modules/simplesqlite/default.nix
index 37afa7724873..7272c8866184 100644
--- a/pkgs/development/python-modules/simplesqlite/default.nix
+++ b/pkgs/development/python-modules/simplesqlite/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "SimpleSQLite";
-  version = "1.5.2";
+  version = "1.5.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "thombashi";
     repo = "SimpleSQLite";
-    rev = "v${version}";
-    hash = "sha256-Yr17T0/EwVaOjG+mzdxopivj0fuvQdZdX1bFj8vq0MM=";
+    tag = "v${version}";
+    hash = "sha256-jwty2c8xelLU/m73aodHBj9V9jSw6jjJI7HIzqDTy3A=";
   };
 
   nativeBuildInputs = [ setuptools ];
