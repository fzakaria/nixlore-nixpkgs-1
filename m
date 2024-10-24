From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add greg
Date: Thu, 24 Oct 2024 01:48:02 +0000
Message-ID: <350817.patch.7869ffb01056@nixpkgs.nixlore.dev>
In-Reply-To: <350817@nixpkgs.nixlore.dev>
References: <350817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350817/commits/7869ffb010560c83fa5476fb3a49f66469488eed
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sword/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/sword/package.nix b/pkgs/by-name/sw/sword/package.nix
index c8382ccbaa7c..a893d2e2d414 100644
--- a/pkgs/by-name/sw/sword/package.nix
+++ b/pkgs/by-name/sw/sword/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
       texts in around 100 languages.
     '';
     license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
+    maintainers = with lib.maintainers; [ AndersonTorres greg ];
     platforms = lib.platforms.unix;
   };
 })
