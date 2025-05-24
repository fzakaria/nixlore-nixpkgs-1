From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncspot: ueberzug -> ueberzugpp
Date: Sat, 24 May 2025 13:52:05 +0000
Message-ID: <410527.patch.f21722556f69@nixpkgs.nixlore.dev>
In-Reply-To: <410527@nixpkgs.nixlore.dev>
References: <410527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410527/commits/f21722556f69bcbc3875d297ca6e719a5819e293
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncspot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nc/ncspot/package.nix b/pkgs/by-name/nc/ncspot/package.nix
index 2afbec1ace85..101d8b878683 100644
--- a/pkgs/by-name/nc/ncspot/package.nix
+++ b/pkgs/by-name/nc/ncspot/package.nix
@@ -16,7 +16,7 @@
   python3,
   rustPlatform,
   testers,
-  ueberzug,
+  ueberzugpp,
   withALSA ? stdenv.hostPlatform.isLinux,
   withClipboard ? true,
   withCover ? false,
@@ -53,7 +53,7 @@ rustPlatform.buildRustPackage rec {
     ++ lib.optional stdenv.hostPlatform.isLinux openssl
     ++ lib.optional (withALSA || withRodio) alsa-lib
     ++ lib.optional withClipboard libxcb
-    ++ lib.optional withCover ueberzug
+    ++ lib.optional withCover ueberzugpp
     ++ lib.optional (withMPRIS || withNotify) dbus
     ++ lib.optional withNcurses ncurses
     ++ lib.optional withPortAudio portaudio
