From: "laalsaas" <laalsaas@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] percona-xtrabackup: 8.0.35-31 -> 8.0.35-32
Date: Wed, 29 Jan 2025 20:24:37 +0000
Message-ID: <377808.patch.4fef8159cccd@nixpkgs.nixlore.dev>
In-Reply-To: <377808@nixpkgs.nixlore.dev>
References: <377808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377808/commits/4fef8159cccd6ce4218931e8e76cc8e8f85f6d5a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ff2495ce6df5abc2e22c056b5a189e95c6125add)
---
 pkgs/tools/backup/percona-xtrabackup/8_0.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/backup/percona-xtrabackup/8_0.nix b/pkgs/tools/backup/percona-xtrabackup/8_0.nix
index c9822f1ec84c..fe335b852064 100644
--- a/pkgs/tools/backup/percona-xtrabackup/8_0.nix
+++ b/pkgs/tools/backup/percona-xtrabackup/8_0.nix
@@ -3,8 +3,8 @@
 callPackage ./generic.nix (
   args
   // {
-    version = "8.0.35-31";
-    hash = "sha256-KHfgSi9bQlqsi5aDRBlSpdZgMfOrAwHK51k8KhQ9Udg=";
+    version = "8.0.35-32";
+    hash = "sha256-aNnAlhhzZ6636dzOz4FFDEE4Mb450HGU42cJrM21GdQ=";
 
     # includes https://github.com/Percona-Lab/libkmip.git
     fetchSubmodules = true;
