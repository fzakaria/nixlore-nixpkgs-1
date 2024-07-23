From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gogdl: 1.1.0 -> 1.1.1
Date: Tue, 23 Jul 2024 12:05:54 +0000
Message-ID: <329390.patch.aaf4754c48ff@nixpkgs.nixlore.dev>
In-Reply-To: <329390@nixpkgs.nixlore.dev>
References: <329390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329390/commits/aaf4754c48ff5002ec7eb6db087f7944968a8c72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gogdl/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/gogdl/default.nix b/pkgs/games/gogdl/default.nix
index 5e47713f314c..dacf8a2f9fc5 100644
--- a/pkgs/games/gogdl/default.nix
+++ b/pkgs/games/gogdl/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonApplication rec {
   pname = "gogdl";
-  version = "1.1.0";
+  version = "1.1.1";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "Heroic-Games-Launcher";
     repo = "heroic-gogdl";
-    rev = "7c9a6f43043e04763d4b06d09f420bda2baa98ce";
-    hash = "sha256-9SJ/DjxqYmvaVxEGxhnalZkr9yZhEOb0AzXYPBfUss4=";
+    rev = "b1d9792f4b6c60382a88f09d03d6ed63afcc0310";
+    hash = "sha256-/J50pRbc3iua86HES/3RUIeamz/abh8wo0c/yegC4cM=";
   };
 
   disabled = pythonOlder "3.8";
