From: "Cole Mickens" <cole.mickens@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.nix_2_16: 2.16.1 -> 2.16.2
Date: Fri, 20 Oct 2023 08:42:33 +0000
Message-ID: <262236.patch.f423b624bd87@nixpkgs.nixlore.dev>
In-Reply-To: <262236@nixpkgs.nixlore.dev>
References: <262236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262236/commits/f423b624bd8713160bede555202a842db60b0818
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 01335fcc7426..f0ca0a5bdd03 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -182,8 +182,8 @@ in lib.makeExtensible (self: ({
   };
 
   nix_2_16 = common {
-    version = "2.16.1";
-    hash = "sha256-/XCWa2osNFIpPC5MkxlX6qTZf/DaTLwS3LWN0SRFiuU=";
+    version = "2.16.2";
+    hash = "sha256-VXIYCDkvAWeMoU0W2ZI0TeOszCZA1o8trz6YCPFD5ac=";
   };
 
   nix_2_17 = common {
