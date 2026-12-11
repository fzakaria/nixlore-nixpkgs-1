From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] media-downloader: 5.6.8 -> 5.6.9
Date: Fri, 11 Dec 2026 14:09:13 +0000
Message-ID: <600828.patch.fb4b577b1d0b@nixpkgs.nixlore.dev>
In-Reply-To: <600828@nixpkgs.nixlore.dev>
References: <600828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600828/commits/fb4b577b1d0bd72e3dcab4054633ebb36c8bd855
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/media-downloader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/media-downloader/package.nix b/pkgs/by-name/me/media-downloader/package.nix
index 40d869645657..bed721781384 100644
--- a/pkgs/by-name/me/media-downloader/package.nix
+++ b/pkgs/by-name/me/media-downloader/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "media-downloader";
-  version = "5.6.8";
+  version = "5.6.9";
 
   src = fetchFromGitHub {
     owner = "mhogomchungu";
     repo = "media-downloader";
     rev = finalAttrs.version;
-    hash = "sha256-IgA+RZp20GXAboNJrJPPKIZvSMEl7Zf1EJ8aIroU9Vo=";
+    hash = "sha256-vkE76JuuB18c2Cf0K65s8Fi0o1GbkjQQAQgeCwzWoc4=";
   };
 
   postPatch = ''
