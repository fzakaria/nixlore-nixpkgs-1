From: =?utf-8?q?Mart=C3=ADn_Cigorraga?= <cig0.github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lmstudio: remove drupol from maintainers
Date: Mon, 27 May 2024 03:19:57 +0000
Message-ID: <314992.patch.f847c10505d3@nixpkgs.nixlore.dev>
In-Reply-To: <314992@nixpkgs.nixlore.dev>
References: <314992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314992/commits/f847c10505d3b00d5bca3860b1a82283f745fa3a
X-GitHub-Login: cig0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmstudio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lm/lmstudio/package.nix b/pkgs/by-name/lm/lmstudio/package.nix
index d18c76acefd7..e188ca821160 100644
--- a/pkgs/by-name/lm/lmstudio/package.nix
+++ b/pkgs/by-name/lm/lmstudio/package.nix
@@ -11,7 +11,7 @@ let
     homepage = "https://lmstudio.ai/";
     license = lib.licenses.unfree;
     mainProgram = "lmstudio";
-    maintainers = with lib.maintainers; [ drupol eeedean ];
+    maintainers = with lib.maintainers; [ eeedean ];
     platforms = lib.platforms.linux ++ [ "aarch64-darwin" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
