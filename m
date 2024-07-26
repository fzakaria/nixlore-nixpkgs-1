From: "jh-devv" <jesper.halenius@jh-devv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] cosmic-player: fix typo
Date: Fri, 26 Jul 2024 12:54:07 +0000
Message-ID: <330167.patch.797d4be2bd15@nixpkgs.nixlore.dev>
In-Reply-To: <330167@nixpkgs.nixlore.dev>
References: <330167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330167/commits/797d4be2bd15c6d56550e6eacc84561eee4eb7e7
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/co/cosmic-player/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
index ded099d420a7..07b40cca5788 100644
--- a/pkgs/by-name/co/cosmic-player/package.nix
+++ b/pkgs/by-name/co/cosmic-player/package.nix
@@ -90,7 +90,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/pop-os/cosmic-player";
     description = "Media Player for the COSMIC Desktop Environment";
     license = lib.licenses.gpl3Only;
-    maintainers = with maintainers; [ jh-devv ];
+    maintainers = with lib.maintainers; [ jh-devv ];
     platforms = platforms.linux;
   };
 }
