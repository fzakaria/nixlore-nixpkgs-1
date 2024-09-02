From: "Scott Edlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfsprogs: update homepage
Date: Mon, 02 Sep 2024 12:28:38 +0000
Message-ID: <338994.patch.d754e0849c9c@nixpkgs.nixlore.dev>
In-Reply-To: <338994@nixpkgs.nixlore.dev>
References: <338994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338994/commits/d754e0849c9cb1fb98411960ec84aab081920b38
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/xfsprogs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/xfsprogs/default.nix b/pkgs/tools/filesystems/xfsprogs/default.nix
index 5020a7facf43..a95309053ad0 100644
--- a/pkgs/tools/filesystems/xfsprogs/default.nix
+++ b/pkgs/tools/filesystems/xfsprogs/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
   };
 
   meta = with lib; {
-    homepage = "https://xfs.org/";
+    homepage = "https://xfs.wiki.kernel.org";
     description = "SGI XFS utilities";
     license = with licenses; [ gpl2Only lgpl21 gpl3Plus ];  # see https://git.kernel.org/pub/scm/fs/xfs/xfsprogs-dev.git/tree/debian/copyright
     platforms = platforms.linux;
