From: "Schiriki" <schiriki@raps2.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Change ueberzug to ueberzugpp
Date: Sat, 22 Jun 2024 12:05:15 +0000
Message-ID: <321746.patch.84cd4b8474d4@nixpkgs.nixlore.dev>
In-Reply-To: <321746@nixpkgs.nixlore.dev>
References: <321746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321746/commits/84cd4b8474d48c88de2b3cc9f64a5c42b0a60fba
X-GitHub-Login: Schiriki123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/ncspot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/ncspot/default.nix b/pkgs/applications/audio/ncspot/default.nix
index 4d7229c1c6c0..2c985a13dcf3 100644
--- a/pkgs/applications/audio/ncspot/default.nix
+++ b/pkgs/applications/audio/ncspot/default.nix
@@ -38,7 +38,7 @@ rustPlatform.buildRustPackage rec {
     ++ lib.optional stdenv.isLinux openssl
     ++ lib.optional withALSA alsa-lib
     ++ lib.optional withClipboard libxcb
-    ++ lib.optional withCover ueberzug
+    ++ lib.optional withCover ueberzugpp
     ++ lib.optional withPulseAudio libpulseaudio
     ++ lib.optional withPortAudio portaudio
     ++ lib.optional (withMPRIS || withNotify) dbus
