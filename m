From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] bottom: add maintainer gepbird
Date: Sat, 30 Nov 2024 21:56:28 +0000
Message-ID: <360568.patch.c2841d774b23@nixpkgs.nixlore.dev>
In-Reply-To: <360568@nixpkgs.nixlore.dev>
References: <360568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360568/commits/c2841d774b231b88a0e18b9073d08ef9ffd4566d
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bottom/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bo/bottom/package.nix b/pkgs/by-name/bo/bottom/package.nix
index a91bdf353682..3fc07d6b2411 100644
--- a/pkgs/by-name/bo/bottom/package.nix
+++ b/pkgs/by-name/bo/bottom/package.nix
@@ -64,6 +64,7 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [
       berbiche
       figsoda
+      gepbird
     ];
   };
 }
