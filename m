From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] spotifyd: add getchoo as maintainer
Date: Fri, 12 Jul 2024 22:31:40 +0000
Message-ID: <326670.patch.13c5512f1e14@nixpkgs.nixlore.dev>
In-Reply-To: <326670@nixpkgs.nixlore.dev>
References: <326670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326670/commits/13c5512f1e1462b80eb66dcd209c587c2228da7c
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotifyd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sp/spotifyd/package.nix b/pkgs/by-name/sp/spotifyd/package.nix
index 29a739f177cb..ff4c03e28e33 100644
--- a/pkgs/by-name/sp/spotifyd/package.nix
+++ b/pkgs/by-name/sp/spotifyd/package.nix
@@ -62,6 +62,7 @@ rustPackages.rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [
       anderslundstedt
       Br1ght0ne
+      getchoo
     ];
     platforms = lib.platforms.unix;
     mainProgram = "spotifyd";
