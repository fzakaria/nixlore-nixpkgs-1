From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ccextractor: adopt
Date: Thu, 01 Aug 2024 21:35:46 +0000
Message-ID: <331615.patch.98002580a9da@nixpkgs.nixlore.dev>
In-Reply-To: <331615@nixpkgs.nixlore.dev>
References: <331615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331615/commits/98002580a9da497482cd644f45d1563d23bdf5d7
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did once try to use this program (although it didn’t work, if I
recall correctly), so I guess I have no excuse not to…

If someone else stepped up to maintain this that would be better,
though.
---
 pkgs/by-name/cc/ccextractor/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cc/ccextractor/package.nix b/pkgs/by-name/cc/ccextractor/package.nix
index f1f0309e6b73..fb0309555563 100644
--- a/pkgs/by-name/cc/ccextractor/package.nix
+++ b/pkgs/by-name/cc/ccextractor/package.nix
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     # during Linking C executable ccextractor
     broken = stdenv.isAarch64;
     license = lib.licenses.gpl2Only;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.emily ];
     mainProgram = "ccextractor";
   };
 })
