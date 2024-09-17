From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rdiff-backup: add meta.mainProgram
Date: Tue, 17 Sep 2024 22:21:40 +0000
Message-ID: <342667.patch.89218ef54e90@nixpkgs.nixlore.dev>
In-Reply-To: <342667@nixpkgs.nixlore.dev>
References: <342667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342667/commits/89218ef54e90ba17ce95055ee5fde1cb8b173502
X-GitHub-Login: github-actions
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
