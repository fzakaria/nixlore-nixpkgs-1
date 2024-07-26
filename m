From: "jh-devv" <jesper.halenius@jh-devv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] cosmic-player: fix typo
Date: Fri, 26 Jul 2024 12:54:06 +0000
Message-ID: <330167.patch.02500af0b7bf@nixpkgs.nixlore.dev>
In-Reply-To: <330167@nixpkgs.nixlore.dev>
References: <330167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330167/commits/02500af0b7bfce6a8aa83c4d36dc0c65ac96a4f9
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/co/cosmic-player/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
index 153f3eadd8d2..ded099d420a7 100644
--- a/pkgs/by-name/co/cosmic-player/package.nix
+++ b/pkgs/by-name/co/cosmic-player/package.nix
@@ -89,7 +89,7 @@ rustPlatform.buildRustPackage rec {
   meta = {
     homepage = "https://github.com/pop-os/cosmic-player";
     description = "Media Player for the COSMIC Desktop Environment";
-    license = licenses.gpl3Only;
+    license = lib.licenses.gpl3Only;
     maintainers = with maintainers; [ jh-devv ];
     platforms = platforms.linux;
   };
