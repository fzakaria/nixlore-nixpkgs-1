From: "kafu-densha" <git@kafu.observer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] cups: add kafu-densha to maintainers
Date: Sat, 12 Dec 2026 15:19:43 +0000
Message-ID: <601400.patch.2abc4c136277@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/2abc4c13627745729ec51105a40c6446d13a12e9
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151943.810_1gHMN86KL_o1JEQT1EZOffTabn1VQnN7TwtIMvs@z>

---
 pkgs/by-name/cu/cups/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
index a570a279ab0b..e14a82b24109 100644
--- a/pkgs/by-name/cu/cups/package.nix
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -195,6 +195,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       nick-linux
+      kafu-densha
     ];
     platforms = lib.platforms.unix;
     pkgConfigModules = [ "cups" ];
