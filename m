From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enable checkMeta
Date: Tue, 14 Nov 2023 17:55:07 +0000
Message-ID: <267497.patch.d1d770803f64@nixpkgs.nixlore.dev>
In-Reply-To: <267497@nixpkgs.nixlore.dev>
References: <267497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267497/commits/d1d770803f645e6ebc4d8e70a49555eba2e94628
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will maybe make the ofborg evaluation-performance more accurate
---
 pkgs/top-level/config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 5e25231d957c..181b80705260 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -140,7 +140,7 @@ let
 
     checkMeta = mkOption {
       type = types.bool;
-      default = false;
+      default = true;
       description = lib.mdDoc ''
         Whether to check that the `meta` attribute of derivations are correct during evaluation time.
       '';
