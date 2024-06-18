From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] nextcloud29: 29.0.0 -> 29.0.1
Date: Tue, 18 Jun 2024 08:55:23 +0000
Message-ID: <320724.patch.1b7df3b9e533@nixpkgs.nixlore.dev>
In-Reply-To: <320724@nixpkgs.nixlore.dev>
References: <320724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320724/commits/1b7df3b9e53341df695795ef468d70dffcf2c356
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://nextcloud.com/changelog/#29-0-1
(cherry picked from commit ff64ac2e176d2a71d5b07c1ea88512b73fc38e43)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index e64a496c1ccb..9fbf04cbd5e1 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -74,8 +74,8 @@ in {
   };
 
   nextcloud29 = generic {
-    version = "29.0.0";
-    hash = "sha256-6bU/ZDK29mRIfThpZF+hIaZM8O1q7oOqVgkD2vhrUr0=";
+    version = "29.0.1";
+    hash = "sha256-dZVG2uz3nKeH7WcFUDaTxttVOqvx165N+neccwmyrak=";
     packages = nextcloud29Packages;
   };
 
