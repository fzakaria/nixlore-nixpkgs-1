From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] triforce-lv2: restrict platforms to `"aarch64-linux"` only
Date: Wed, 25 Jun 2025 00:22:50 +0000
Message-ID: <419729.patch.edc4fedd7f01@nixpkgs.nixlore.dev>
In-Reply-To: <419729@nixpkgs.nixlore.dev>
References: <419729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419729/commits/edc4fedd7f01fa6eacd0d2395895909fea19e7f1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/triforce-lv2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/triforce-lv2/package.nix b/pkgs/by-name/tr/triforce-lv2/package.nix
index 6ad7d5e6059c..e52a62ef43c5 100644
--- a/pkgs/by-name/tr/triforce-lv2/package.nix
+++ b/pkgs/by-name/tr/triforce-lv2/package.nix
@@ -55,6 +55,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       normalcea
       yuka
     ];
-    platforms = lib.platforms.linux;
+    platforms = [ "aarch64-linux" ];
   };
 })
