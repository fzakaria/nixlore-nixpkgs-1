From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/by-name/re/realm-studio/package.nix
Date: Tue, 09 Jul 2024 23:17:25 +0000
Message-ID: <325967.patch.416ce2c4fbd4@nixpkgs.nixlore.dev>
In-Reply-To: <325967@nixpkgs.nixlore.dev>
References: <325967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325967/commits/416ce2c4fbd47c0fa325ff7cca14d92ad4f0263f
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/realm-studio/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/re/realm-studio/package.nix b/pkgs/by-name/re/realm-studio/package.nix
index 3683b33f9bc0..99ab1e990288 100644
--- a/pkgs/by-name/re/realm-studio/package.nix
+++ b/pkgs/by-name/re/realm-studio/package.nix
@@ -6,7 +6,6 @@
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
-
   pname = "realm-studio";
   version = "15.2.1";
 
