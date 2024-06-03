From: =?utf-8?q?Mart=C3=ADn_Cigorraga?= <cig0.github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lmstudio: adding cig0 to maintainers
Date: Mon, 03 Jun 2024 19:42:02 +0000
Message-ID: <317012.patch.505f6f4e1578@nixpkgs.nixlore.dev>
In-Reply-To: <317012@nixpkgs.nixlore.dev>
References: <317012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317012/commits/505f6f4e15787d72b703f857333580b6e6b824d2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 09fd8184726619fe9cd2096f54c9f2d24dc9fe7f)
---
 pkgs/by-name/lm/lmstudio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lm/lmstudio/package.nix b/pkgs/by-name/lm/lmstudio/package.nix
index e188ca821160..e784a1ce51b0 100644
--- a/pkgs/by-name/lm/lmstudio/package.nix
+++ b/pkgs/by-name/lm/lmstudio/package.nix
@@ -11,7 +11,7 @@ let
     homepage = "https://lmstudio.ai/";
     license = lib.licenses.unfree;
     mainProgram = "lmstudio";
-    maintainers = with lib.maintainers; [ eeedean ];
+    maintainers = with lib.maintainers; [ cig0 eeedean ];
     platforms = lib.platforms.linux ++ [ "aarch64-darwin" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
