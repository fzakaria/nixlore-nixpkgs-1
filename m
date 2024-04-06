From: "Vladimir Panteleev" <git@cy.md>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hax11: add cybershadow to maintainers
Date: Sat, 06 Apr 2024 06:49:57 +0000
Message-ID: <302021.patch.8bb8cb8f13dc@nixpkgs.nixlore.dev>
In-Reply-To: <302021@nixpkgs.nixlore.dev>
References: <302021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302021/commits/8bb8cb8f13dc2ba120e101d574cd27b82601cf3c
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/hax11/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/hax11/default.nix b/pkgs/development/libraries/hax11/default.nix
index 608411ec71f1..42851f0cf300 100644
--- a/pkgs/development/libraries/hax11/default.nix
+++ b/pkgs/development/libraries/hax11/default.nix
@@ -44,7 +44,7 @@ multiStdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/CyberShadow/hax11";
     description = "Hackbrary to Hook and Augment X11 protocol calls";
     license = with lib.licenses; [ mit ];
-    maintainers = with lib.maintainers; [ AndersonTorres ];
+    maintainers = with lib.maintainers; [ AndersonTorres cybershadow ];
     platforms = lib.platforms.linux;
   };
 })
