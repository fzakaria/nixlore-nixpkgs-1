From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/32] ares: remove AndersonTorres from maintainers
Date: Sun, 09 Feb 2025 23:40:11 +0000
Message-ID: <380760.patch.44d90a4b0fe5@nixpkgs.nixlore.dev>
In-Reply-To: <380760@nixpkgs.nixlore.dev>
References: <380760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380760/commits/44d90a4b0fe551b1477d8b7611a3ebd4d0dd6fdb
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/ares/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ar/ares/package.nix b/pkgs/by-name/ar/ares/package.nix
index f712b24feb9d..88eb15d2c6ff 100644
--- a/pkgs/by-name/ar/ares/package.nix
+++ b/pkgs/by-name/ar/ares/package.nix
@@ -101,11 +101,8 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "ares";
     maintainers = with lib.maintainers; [
       Madouura
-      AndersonTorres
     ];
     platforms = lib.platforms.unix;
     broken = stdenv.hostPlatform.isDarwin;
   };
 })
-# TODO: select between Qt and GTK3
-# TODO: call Darwin hackers to deal with specific errors
