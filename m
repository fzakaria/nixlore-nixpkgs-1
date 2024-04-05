From: "not_leader" <notleader1@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] Revert "maintainers: add not_leader"
Date: Fri, 05 Apr 2024 16:20:03 +0000
Message-ID: <301876.patch.e042e78f44ae@nixpkgs.nixlore.dev>
In-Reply-To: <301876@nixpkgs.nixlore.dev>
References: <301876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301876/commits/e042e78f44ae17527ad34bcf5d709fbba43f6d4d
X-GitHub-Login: not-leader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f3c76cdc94db718e1d149ce5639c5175df6ee26a.
---
 maintainers/maintainer-list.nix     | 7 -------
 pkgs/by-name/qp/qpakman/package.nix | 2 +-
 2 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0866d557a367..c881ea483e57 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14387,13 +14387,6 @@
       fingerprint = "BE62 7373 8E61 6D6D 1B3A  08E8 A21A 0202 4881 6103";
     }];
   };
-  not_leader = {
-    email = "notleader1@outlook.com";
-    matrix = "@not-leader:envs.net";
-    github = "not-leader";
-    githubId = 73873702;
-    name = "not_leader";
-  };
   not-my-segfault = {
     email = "michal@tar.black";
     matrix = "@michal:tar.black";
diff --git a/pkgs/by-name/qp/qpakman/package.nix b/pkgs/by-name/qp/qpakman/package.nix
index cad8e97b0238..2c842f83b4d8 100644
--- a/pkgs/by-name/qp/qpakman/package.nix
+++ b/pkgs/by-name/qp/qpakman/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation {
     homepage = "https://github.com/fhomolka/qpakman";
     description = "A command-line tool for managing PAK and WAD files from QuakeI/II & Hexen II";
     license = licenses.gpl2Plus;
-    maintainers = [ maintainers.not_leader ];
+    maintainers = [ ];
     platforms = platforms.unix;
     mainProgram = "qpakman";
   };
