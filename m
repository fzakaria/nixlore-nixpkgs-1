From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "erofs-utils: add jmbaur as maintainer"
Date: Sun, 18 Aug 2024 13:17:32 +0000
Message-ID: <335604.patch.52ee4c79f6f5@nixpkgs.nixlore.dev>
In-Reply-To: <335604@nixpkgs.nixlore.dev>
References: <335604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335604/commits/52ee4c79f6f502c1a4e90e910819da83340f2818
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3dd73bf8022999ae50df46cf2af9973d3bdec0cf.
---
 pkgs/tools/filesystems/erofs-utils/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/erofs-utils/default.nix b/pkgs/tools/filesystems/erofs-utils/default.nix
index 9c9aa2d993f2..5bfd77cb56ab 100644
--- a/pkgs/tools/filesystems/erofs-utils/default.nix
+++ b/pkgs/tools/filesystems/erofs-utils/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Userspace utilities for linux-erofs file system";
     changelog = "https://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs-utils.git/tree/ChangeLog?h=v${version}";
     license = with licenses; [ gpl2Plus ];
-    maintainers = with maintainers; [ ehmry nikstur jmbaur ];
+    maintainers = with maintainers; [ ehmry nikstur ];
     platforms = platforms.unix;
   };
 })
