From: "Cole Mickens" <cole.mickens@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.nix_2_16: 2.16.1 -> 2.16.2
Date: Fri, 20 Oct 2023 10:23:47 +0000
Message-ID: <262259.patch.55beccc92123@nixpkgs.nixlore.dev>
In-Reply-To: <262259@nixpkgs.nixlore.dev>
References: <262259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262259/commits/55beccc921232782e9041b9c99fab7c9be0ac562
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f423b624bd8713160bede555202a842db60b0818)
---
 pkgs/tools/package-management/nix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 4a0c5a7f296d..094ae0076d26 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -183,8 +183,8 @@ in lib.makeExtensible (self: {
   };
 
   nix_2_16 = common {
-    version = "2.16.1";
-    hash = "sha256-/XCWa2osNFIpPC5MkxlX6qTZf/DaTLwS3LWN0SRFiuU=";
+    version = "2.16.2";
+    hash = "sha256-VXIYCDkvAWeMoU0W2ZI0TeOszCZA1o8trz6YCPFD5ac=";
   };
 
   nix_2_17 = common {
