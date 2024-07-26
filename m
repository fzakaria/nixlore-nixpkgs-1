From: "jh-devv" <jesper.halenius@jh-devv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] cosmic-player: fix typo
Date: Fri, 26 Jul 2024 12:54:08 +0000
Message-ID: <330167.patch.4c200b9cdc50@nixpkgs.nixlore.dev>
In-Reply-To: <330167@nixpkgs.nixlore.dev>
References: <330167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330167/commits/4c200b9cdc50dbce5f88a584380ea9becb5e9a53
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/co/cosmic-player/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
index 07b40cca5788..4b1ddb4d82d0 100644
--- a/pkgs/by-name/co/cosmic-player/package.nix
+++ b/pkgs/by-name/co/cosmic-player/package.nix
@@ -91,6 +91,6 @@ rustPlatform.buildRustPackage rec {
     description = "Media Player for the COSMIC Desktop Environment";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ jh-devv ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 }
