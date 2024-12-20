From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] percona-xtrabackup_8_4: 8.4.0-1 -> 8.4.0-2
Date: Fri, 20 Dec 2024 18:46:38 +0000
Message-ID: <366897.patch.7faad36f6084@nixpkgs.nixlore.dev>
In-Reply-To: <366897@nixpkgs.nixlore.dev>
References: <366897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366897/commits/7faad36f60844f561fb6c003594b03136a9c4c08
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
