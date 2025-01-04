From: =?utf-8?q?Andr=C3=A9_Kugland?= <kugland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subtitlecomposer: ffmpeg_6 as dependency
Date: Sat, 04 Jan 2025 16:18:19 +0000
Message-ID: <370892.patch.44eff79cd31c@nixpkgs.nixlore.dev>
In-Reply-To: <370892@nixpkgs.nixlore.dev>
References: <370892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370892/commits/44eff79cd31cb79134989c7b9f315f391440d035
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a7b23c8dc4efae88aba9cd972aa30ee21fc5f62a)
---
 pkgs/by-name/su/subtitlecomposer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/subtitlecomposer/package.nix b/pkgs/by-name/su/subtitlecomposer/package.nix
index b7ceb21b7ab5..09a9ff32d277 100644
--- a/pkgs/by-name/su/subtitlecomposer/package.nix
+++ b/pkgs/by-name/su/subtitlecomposer/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitLab,
   cmake,
   extra-cmake-modules,
-  ffmpeg,
+  ffmpeg_6,
   openal,
   stdenv,
   libsForQt5,
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs =
     [
-      ffmpeg
+      ffmpeg_6
       openal
     ]
     ++ (with libsForQt5; [
