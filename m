From: "Nicky Mouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] Update generic.nix: github.com -> git.ffmpeg.org
Date: Wed, 19 Feb 2025 02:04:25 +0000
Message-ID: <383233.patch.26c9c2b2441f@nixpkgs.nixlore.dev>
In-Reply-To: <383233@nixpkgs.nixlore.dev>
References: <383233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383233/commits/26c9c2b2441ff20585a00c0123854b245fcb1647
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 06f38d921004..c4c0438fea6d 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -475,8 +475,8 @@ stdenv.mkDerivation (finalAttrs: {
       })
       # Fix https://github.com/NixOS/nixpkgs/issues/383210
       (fetchpatch {
-        url = "https://github.com/FFmpeg/FFmpeg/commit/099f88b8641dfc299f3896d17d9addc5b9ae7799.patch";
-        hash = "sha256-OzRWpkxmY9UlnBR0w3hL4wykVVc0HJfw5Sefh3uJAsg=";
+        url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/4571c80b404fef48d649c71a059d8d00c5275c95";
+        hash = "sha256-2bfLulG0EElxdaaTQI/ZfoJf4iX29xB6ufdDKQeEnQw=";
       })
     ];
 
