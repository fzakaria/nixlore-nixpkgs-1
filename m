From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] percona-xtrabackup_8_4: 8.4.0-1 -> 8.4.0-2
Date: Fri, 20 Dec 2024 18:46:24 +0000
Message-ID: <366896.patch.5d7be7f8289a@nixpkgs.nixlore.dev>
In-Reply-To: <366896@nixpkgs.nixlore.dev>
References: <366896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366896/commits/5d7be7f8289a0db845979128dabc8aca5ee38679
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release notes:
https://docs.percona.com/percona-xtrabackup/8.4/release-notes/8.4.0-2.html

(cherry picked from commit f1d219d74d0b8616a4a807bab7d937a9ac390cc0)
---
 pkgs/tools/backup/percona-xtrabackup/8_4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/backup/percona-xtrabackup/8_4.nix b/pkgs/tools/backup/percona-xtrabackup/8_4.nix
index 47efd663a1d4..82f2ab5ea95d 100644
--- a/pkgs/tools/backup/percona-xtrabackup/8_4.nix
+++ b/pkgs/tools/backup/percona-xtrabackup/8_4.nix
@@ -3,8 +3,8 @@
 callPackage ./generic.nix (
   args
   // {
-    version = "8.4.0-1";
-    hash = "sha256-2tWRRYH0P0HZsWTxeuvDeVWvDwqjjdv6J7YiZwoTKtM=";
+    version = "8.4.0-2";
+    hash = "sha256-ClW/B175z/sxF/MT9iHW1Wtr0ere63tIgUpcMp1IfTs=";
 
     # includes https://github.com/Percona-Lab/libkmip.git
     fetchSubmodules = true;
