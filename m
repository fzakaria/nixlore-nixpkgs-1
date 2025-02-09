From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/32] fceux: remove AndersonTorres from maintainers
Date: Sun, 09 Feb 2025 23:40:18 +0000
Message-ID: <380760.patch.5918dd7f6b3f@nixpkgs.nixlore.dev>
In-Reply-To: <380760@nixpkgs.nixlore.dev>
References: <380760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380760/commits/5918dd7f6b3fac3d07ca2cfc9013ae1e3a50d50d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fceux/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fc/fceux/package.nix b/pkgs/by-name/fc/fceux/package.nix
index c0355e9e30ec..7f01638b96c5 100644
--- a/pkgs/by-name/fc/fceux/package.nix
+++ b/pkgs/by-name/fc/fceux/package.nix
@@ -67,7 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = with lib.licenses; [ gpl2Plus ];
     mainProgram = "fceux";
     maintainers = with lib.maintainers; [
-      AndersonTorres
       sbruder
     ];
     platforms = lib.platforms.linux;
