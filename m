From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pixi: add xiaoxiangmoe to maintainers
Date: Wed, 08 Jan 2025 15:54:00 +0000
Message-ID: <372173.patch.4ecde0b998c7@nixpkgs.nixlore.dev>
In-Reply-To: <372173@nixpkgs.nixlore.dev>
References: <372173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372173/commits/4ecde0b998c78c9e046c26587fcb7a5116146646
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pi/pixi/package.nix b/pkgs/by-name/pi/pixi/package.nix
index 951f571b80b7..dd1d6de7f5b7 100644
--- a/pkgs/by-name/pi/pixi/package.nix
+++ b/pkgs/by-name/pi/pixi/package.nix
@@ -74,6 +74,7 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [
       aaronjheng
       edmundmiller
+      xiaoxiangmoe
     ];
     mainProgram = "pixi";
   };
