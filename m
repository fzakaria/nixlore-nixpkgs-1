From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/32] libpkgconf: remove AndersonTorres from maintainers
Date: Sun, 09 Feb 2025 23:40:25 +0000
Message-ID: <380760.patch.01e33f484dd4@nixpkgs.nixlore.dev>
In-Reply-To: <380760@nixpkgs.nixlore.dev>
References: <380760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380760/commits/01e33f484dd42074cbb63f2e9a7f217879241dfd
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpkgconf/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/li/libpkgconf/package.nix b/pkgs/by-name/li/libpkgconf/package.nix
index fb9e541fb242..1e2472880193 100644
--- a/pkgs/by-name/li/libpkgconf/package.nix
+++ b/pkgs/by-name/li/libpkgconf/package.nix
@@ -71,7 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "pkgconf";
     maintainers = with lib.maintainers; [
       zaninime
-      AndersonTorres
     ];
     platforms = lib.platforms.all;
   };
