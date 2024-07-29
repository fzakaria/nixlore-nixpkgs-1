From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/misc/zf/default.nix
Date: Mon, 29 Jul 2024 16:23:29 +0000
Message-ID: <330890.patch.12513208b9ac@nixpkgs.nixlore.dev>
In-Reply-To: <330890@nixpkgs.nixlore.dev>
References: <330890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330890/commits/12513208b9ac3191bfbf4af40d7a313bef3a2c28
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/zf/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/zf/default.nix b/pkgs/tools/misc/zf/default.nix
index 64d27caf873c..c04fa13e2ca8 100644
--- a/pkgs/tools/misc/zf/default.nix
+++ b/pkgs/tools/misc/zf/default.nix
@@ -23,7 +23,6 @@ stdenv.mkDerivation (finalAttrs: {
     zig_0_13.hook
   ];
 
-  # ln -s fails with error: ... RenameAcrossMountPoints
   postPatch = ''
     cp -a ${callPackage ./deps.nix { }}/. $ZIG_GLOBAL_CACHE_DIR/p
   '';
