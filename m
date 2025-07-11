From: "nick" <nickyboy04@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] style: update pkgs/by-name/ae/aerospace/package.nix
Date: Fri, 11 Jul 2025 03:12:40 +0000
Message-ID: <424214.patch.3ec61bf6d812@nixpkgs.nixlore.dev>
In-Reply-To: <424214@nixpkgs.nixlore.dev>
References: <424214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424214/commits/3ec61bf6d8128280362acd37ca138759055bc779
X-GitHub-Login: ok-nick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alexandru Nechita <45104896+alexandru0-dev@users.noreply.github.com>
---
 pkgs/by-name/ae/aerospace/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
index 1cf1b148e4b5..103174dfdbaf 100644
--- a/pkgs/by-name/ae/aerospace/package.nix
+++ b/pkgs/by-name/ae/aerospace/package.nix
@@ -55,7 +55,10 @@ stdenv.mkDerivation {
     homepage = "https://github.com/nikitabobko/AeroSpace";
     description = "i3-like tiling window manager for macOS";
     platforms = lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ alexandru0-dev ok-nick ];
+    maintainers = with lib.maintainers; [
+      alexandru0-dev
+      ok-nick
+    ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 }
