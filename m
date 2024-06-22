From: "Schiriki" <schiriki@raps2.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ncspot: change ueberzug to ueberzugpp
Date: Sat, 22 Jun 2024 12:05:14 +0000
Message-ID: <321746.patch.584d8ea35aff@nixpkgs.nixlore.dev>
In-Reply-To: <321746@nixpkgs.nixlore.dev>
References: <321746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321746/commits/584d8ea35aff6369edf28596519c1cd2cc17dd8c
X-GitHub-Login: Schiriki123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/ncspot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/ncspot/default.nix b/pkgs/applications/audio/ncspot/default.nix
index d5abb66d2398..4d7229c1c6c0 100644
--- a/pkgs/applications/audio/ncspot/default.nix
+++ b/pkgs/applications/audio/ncspot/default.nix
@@ -8,7 +8,7 @@
 , Cocoa
 , withALSA ? false, alsa-lib
 , withClipboard ? true, libxcb, python3
-, withCover ? false, ueberzug
+, withCover ? false, ueberzugpp
 , withPulseAudio ? true, libpulseaudio
 , withPortAudio ? false, portaudio
 , withMPRIS ? true, withNotify ? true, dbus
