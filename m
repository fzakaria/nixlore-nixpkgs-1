From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] pkgs/top-level/release-outpaths-parallel.nix: remove default for attrPathFile argument
Date: Thu, 30 Nov 2023 04:14:01 +0000
Message-ID: <271101.patch.3d62ecd79cff@nixpkgs.nixlore.dev>
In-Reply-To: <271101@nixpkgs.nixlore.dev>
References: <271101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271101/commits/3d62ecd79cffb1d2774df804d394580470806791
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-outpaths-parallel.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/top-level/release-outpaths-parallel.nix b/pkgs/top-level/release-outpaths-parallel.nix
index db3aba6b549e..8c624cb864b1 100644
--- a/pkgs/top-level/release-outpaths-parallel.nix
+++ b/pkgs/top-level/release-outpaths-parallel.nix
@@ -19,10 +19,7 @@ the number of cores -- this helps in two ways:
 , path ? ./../..
 , myChunk
 , numChunks
-
-# This file should contain the result of:
-#   nix-instantiate --eval --strict --json pkgs/top-level/release-attrpaths-superset.nix -A names
-, attrPathFile ? ../../release-attrpaths-superset.out
+, attrPathFile
 }:
 
 let
