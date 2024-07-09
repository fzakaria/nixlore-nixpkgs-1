From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/by-name/re/realm-studio/package.nix
Date: Tue, 09 Jul 2024 23:17:24 +0000
Message-ID: <325967.patch.c5235b16cbaf@nixpkgs.nixlore.dev>
In-Reply-To: <325967@nixpkgs.nixlore.dev>
References: <325967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325967/commits/c5235b16cbaf09886e817b67f2b05852b344f842
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/realm-studio/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/re/realm-studio/package.nix b/pkgs/by-name/re/realm-studio/package.nix
index bab5429b35c3..3683b33f9bc0 100644
--- a/pkgs/by-name/re/realm-studio/package.nix
+++ b/pkgs/by-name/re/realm-studio/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   unzip,
 }:
+
 stdenvNoCC.mkDerivation (finalAttrs: {
 
   pname = "realm-studio";
