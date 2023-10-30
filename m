From: "Cole Mickens" <cole.mickens@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] nixVersions.nix_2_17: 2.17 -> 2.17.1
Date: Mon, 30 Oct 2023 18:39:35 +0000
Message-ID: <264417.patch.80c1aab72515@nixpkgs.nixlore.dev>
In-Reply-To: <264417@nixpkgs.nixlore.dev>
References: <264417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264417/commits/80c1aab725151632ddc2a20caeb914e76dd0673c
X-GitHub-Login: kohrar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 666d1799f38432442b63946318995badf0b7660f)
---
 pkgs/tools/package-management/nix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 3009160eb34a..482f97e5d44d 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -188,8 +188,8 @@ in lib.makeExtensible (self: {
   };
 
   nix_2_17 = common {
-    version = "2.17.0";
-    hash = "sha256-QMYAkdtU+g9HlZKtoJ+AI6TbWzzovKGnPZJHfZdclc8=";
+    version = "2.17.1";
+    hash = "sha256-Q5L+rHzjp0bYuR2ogg+YPCn6isjmlQ4CJVT0zpn/hFc=";
   };
 
   # The minimum Nix version supported by Nixpkgs
