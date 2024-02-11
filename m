From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] nextcloud28: 28.0.1 -> 28.0.2
Date: Sun, 11 Feb 2024 16:54:25 +0000
Message-ID: <288078.patch.6cd52aff4b12@nixpkgs.nixlore.dev>
In-Reply-To: <288078@nixpkgs.nixlore.dev>
References: <288078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288078/commits/6cd52aff4b12886bdc9d3bb88ce8cac901bc62fb
X-GitHub-Login: Wint3rmute
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nextcloud/server/releases/tag/v28.0.2
(cherry picked from commit 8d14ab6c6a67c2d5b128953154cf1c3d2ad48139)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index bdf166399007..dc5ce1cee348 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -67,8 +67,8 @@ in {
   };
 
   nextcloud28 = generic {
-    version = "28.0.1";
-    hash = "sha256-L4BzW0Qwgicv5qO14yE3lX8fxEjHU0K5S1IAspcl86Q=";
+    version = "28.0.2";
+    hash = "sha256-3jTWuvPszqz90TjoVSDNheHSzmeY2f+keKwX6x76HQg=";
     packages = nextcloud28Packages;
   };
 
