From: "Marian Hammer" <marian.hammer@meetwise.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud28: 28.0.2 -> 28.0.3
Date: Thu, 29 Feb 2024 14:34:21 +0000
Message-ID: <292343.patch.acf6041a4f8d@nixpkgs.nixlore.dev>
In-Reply-To: <292343@nixpkgs.nixlore.dev>
References: <292343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292343/commits/acf6041a4f8da0561c7406bcab85abc211d9c2d0
X-GitHub-Login: emhamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nextcloud/server/releases/tag/v28.0.3
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 63f7162fc5d6..7760a65cc9ef 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -55,8 +55,8 @@ in {
   };
 
   nextcloud28 = generic {
-    version = "28.0.2";
-    hash = "sha256-3jTWuvPszqz90TjoVSDNheHSzmeY2f+keKwX6x76HQg=";
+    version = "28.0.3";
+    hash = "sha256-ntQTwN4W9bAzzu/8ypnA1h/GmNvrjbhRrJrfnu+VGQY=";
     packages = nextcloud28Packages;
   };
 
