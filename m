From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] media-downloader: add aleksana as maintainer
Date: Sun, 16 Jun 2024 20:23:23 +0000
Message-ID: <320357.patch.d17b2be69b1b@nixpkgs.nixlore.dev>
In-Reply-To: <320357@nixpkgs.nixlore.dev>
References: <320357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320357/commits/d17b2be69b1bab6b6f2a91de407ac736fe269a4d
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/media-downloader/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/media-downloader/package.nix b/pkgs/by-name/me/media-downloader/package.nix
index 3c75c0c3c53d..8053f6a93ada 100644
--- a/pkgs/by-name/me/media-downloader/package.nix
+++ b/pkgs/by-name/me/media-downloader/package.nix
@@ -57,7 +57,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/mhogomchungu/media-downloader";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ zendo ];
+    maintainers = with lib.maintainers; [
+      zendo
+      aleksana
+    ];
     platforms = lib.platforms.linux;
     mainProgram = "media-downloader";
   };
