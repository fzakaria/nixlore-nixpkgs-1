From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] harvid: unpin FFmpeg 4
Date: Thu, 01 Aug 2024 17:06:02 +0000
Message-ID: <331558.patch.e3c7c5525a8d@nixpkgs.nixlore.dev>
In-Reply-To: <331558@nixpkgs.nixlore.dev>
References: <331558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331558/commits/e3c7c5525a8dec352011d99b81394605913fcb40
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harvid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harvid/package.nix b/pkgs/by-name/ha/harvid/package.nix
index 3e4ce3e39517..35d974a49346 100644
--- a/pkgs/by-name/ha/harvid/package.nix
+++ b/pkgs/by-name/ha/harvid/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   pkg-config,
-  ffmpeg_4,
+  ffmpeg,
   libjpeg,
   libpng,
   nix-update-script,
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
-    ffmpeg_4
+    ffmpeg
     libjpeg
     libpng
   ];
