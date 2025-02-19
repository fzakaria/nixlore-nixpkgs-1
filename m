From: "Nicky Mouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] Update generic.nix: correct fetchpatch hash
Date: Wed, 19 Feb 2025 02:04:24 +0000
Message-ID: <383233.patch.de8e3a789c4b@nixpkgs.nixlore.dev>
In-Reply-To: <383233@nixpkgs.nixlore.dev>
References: <383233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383233/commits/de8e3a789c4b0eefc0ca3b81cca6a0c99c9fadc3
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 80acd51dbab7..06f38d921004 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -476,7 +476,7 @@ stdenv.mkDerivation (finalAttrs: {
       # Fix https://github.com/NixOS/nixpkgs/issues/383210
       (fetchpatch {
         url = "https://github.com/FFmpeg/FFmpeg/commit/099f88b8641dfc299f3896d17d9addc5b9ae7799.patch";
-        hash = "sha256-T9wmV1r0IOnV35pii6JkMkHMs3d4v1Ap1/Hd8FPi/pE=";
+        hash = "sha256-OzRWpkxmY9UlnBR0w3hL4wykVVc0HJfw5Sefh3uJAsg=";
       })
     ];
 
