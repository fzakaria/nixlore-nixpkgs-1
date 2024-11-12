From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] termscp: add maintainer gepbird
Date: Tue, 12 Nov 2024 20:05:24 +0000
Message-ID: <355503.patch.c6452a46659d@nixpkgs.nixlore.dev>
In-Reply-To: <355503@nixpkgs.nixlore.dev>
References: <355503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355503/commits/c6452a46659d242f836a76e2e00ee567b1b9807e
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termscp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/te/termscp/package.nix b/pkgs/by-name/te/termscp/package.nix
index 28c64ca348d0..7c0435b96886 100644
--- a/pkgs/by-name/te/termscp/package.nix
+++ b/pkgs/by-name/te/termscp/package.nix
@@ -61,6 +61,7 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "termscp";
     maintainers = with lib.maintainers; [
       fab
+      gepbird
     ];
     platforms = with lib.platforms; linux ++ darwin;
   };
