From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] termscp: add meta.platforms
Date: Tue, 12 Nov 2024 20:05:21 +0000
Message-ID: <355503.patch.1b4a53797f01@nixpkgs.nixlore.dev>
In-Reply-To: <355503@nixpkgs.nixlore.dev>
References: <355503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355503/commits/1b4a53797f0108e522e9c15cece126e552e9a1df
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/termscp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/termscp/default.nix b/pkgs/tools/networking/termscp/default.nix
index f06b89a973de..549571f720b6 100644
--- a/pkgs/tools/networking/termscp/default.nix
+++ b/pkgs/tools/networking/termscp/default.nix
@@ -81,5 +81,6 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [
       fab
     ];
+    platforms = with lib.platforms; linux ++ darwin;
   };
 }
