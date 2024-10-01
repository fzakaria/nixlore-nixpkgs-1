From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] rdiff-backup: add meta.mainProgram
Date: Tue, 01 Oct 2024 03:22:16 +0000
Message-ID: <345635.patch.89218ef54e90@nixpkgs.nixlore.dev>
In-Reply-To: <345635@nixpkgs.nixlore.dev>
References: <345635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345635/commits/89218ef54e90ba17ce95055ee5fde1cb8b173502
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2d8261dc0940886ffd95848c9e73b77e0caabfb8)
---
 pkgs/tools/backup/rdiff-backup/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/backup/rdiff-backup/default.nix b/pkgs/tools/backup/rdiff-backup/default.nix
index 58605362f065..91f8bc308124 100644
--- a/pkgs/tools/backup/rdiff-backup/default.nix
+++ b/pkgs/tools/backup/rdiff-backup/default.nix
@@ -27,6 +27,7 @@ pypkgs.buildPythonApplication rec {
     homepage = "https://rdiff-backup.net";
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ peterhoeg ];
+    mainProgram = "rdiff-backup";
     platforms = platforms.all;
   };
 }
