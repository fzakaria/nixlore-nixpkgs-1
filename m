From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nextcloud28: 28.0.3 -> 28.0.4
Date: Sun, 31 Mar 2024 00:29:59 +0000
Message-ID: <300349.patch.9b60a09320a0@nixpkgs.nixlore.dev>
In-Reply-To: <300349@nixpkgs.nixlore.dev>
References: <300349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300349/commits/9b60a09320a0749f5d496b8f24752c2a7ac1b4b3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://nextcloud.com/changelog/#28-0-4
(cherry picked from commit 51c9db4e57ef5b10a5ca829e214f82c19c0f1262)
---
 pkgs/servers/nextcloud/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 90e5690aec0f..1e84dcf31d21 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -68,7 +68,7 @@ in {
 
   nextcloud28 = generic {
     version = "28.0.4";
-    hash = "sha256-ntQTwN4W9bAzzu/8ypnA1h/GmNvrjbhRrJrfnu+VGQY=";
+    hash = "sha256-m/7O4eEvukjEnppxyqgcS6ELKIR4f6t11kzP0SKhMBk=";
     packages = nextcloud28Packages;
   };
 
