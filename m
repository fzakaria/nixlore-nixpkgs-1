From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] telegram-desktop.tg_owt: build with ffmpeg_6
Date: Sun, 03 Nov 2024 22:45:37 +0000
Message-ID: <353524.patch.dffac708c3a3@nixpkgs.nixlore.dev>
In-Reply-To: <353524@nixpkgs.nixlore.dev>
References: <353524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353524/commits/dffac708c3a3899acebd467baeef01ecaad5db66
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/telegram/telegram-desktop/tg_owt.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
index 92d1f2fe3c94..a0cf6de02363 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
@@ -9,7 +9,7 @@
   libjpeg,
   openssl,
   libopus,
-  ffmpeg,
+  ffmpeg_6,
   openh264,
   crc32c,
   libvpx,
@@ -68,7 +68,7 @@ stdenv.mkDerivation {
       libjpeg
       openssl
       libopus
-      ffmpeg
+      ffmpeg_6
       openh264
       crc32c
       libvpx
