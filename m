From: "Tiago Dinis" <tiagodinis33@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bombsquad: add coffeeispower maintainer
Date: Sun, 19 May 2024 14:51:23 +0000
Message-ID: <312915.patch.f497bacfa0e1@nixpkgs.nixlore.dev>
In-Reply-To: <312915@nixpkgs.nixlore.dev>
References: <312915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312915/commits/f497bacfa0e1f689927215e5d82ec39e44bab7f5
X-GitHub-Login: coffeeispower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bombsquad/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/bombsquad/package.nix b/pkgs/by-name/bo/bombsquad/package.nix
index 5fee9d25a6c8..0813d02525aa 100644
--- a/pkgs/by-name/bo/bombsquad/package.nix
+++ b/pkgs/by-name/bo/bombsquad/package.nix
@@ -107,7 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
       mit
       unfree
     ];
-    maintainers = with lib.maintainers; [ syedahkam ];
+    maintainers = with lib.maintainers; [ syedahkam coffeeispower ];
     mainProgram = "bombsquad";
     platforms = lib.platforms.linux;
   };
