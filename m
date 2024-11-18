From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] hax11: remove AndersonTorres as maintainer
Date: Mon, 18 Nov 2024 02:44:19 +0000
Message-ID: <356857.patch.cbc8441e0fd7@nixpkgs.nixlore.dev>
In-Reply-To: <356857@nixpkgs.nixlore.dev>
References: <356857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356857/commits/cbc8441e0fd70f4bdf92c52ec0712d2944516903
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hax11/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/hax11/package.nix b/pkgs/by-name/ha/hax11/package.nix
index ea867bdf706e..ee90eb0e727f 100644
--- a/pkgs/by-name/ha/hax11/package.nix
+++ b/pkgs/by-name/ha/hax11/package.nix
@@ -44,7 +44,7 @@ multiStdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/CyberShadow/hax11";
     description = "Hackbrary to Hook and Augment X11 protocol calls";
     license = with lib.licenses; [ mit ];
-    maintainers = with lib.maintainers; [ AndersonTorres cybershadow ];
+    maintainers = with lib.maintainers; [ cybershadow ];
     platforms = lib.platforms.linux;
   };
 })
