From: =?utf-8?q?Mart=C3=ADn_Cigorraga?= <cig0.github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lmstudio: remove drupol from maintainers
Date: Mon, 03 Jun 2024 19:42:01 +0000
Message-ID: <317012.patch.a2aa501396d1@nixpkgs.nixlore.dev>
In-Reply-To: <317012@nixpkgs.nixlore.dev>
References: <317012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317012/commits/a2aa501396d1fd09880c3efff5023cb28d4e5d1d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f847c10505d3b00d5bca3860b1a82283f745fa3a)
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
