From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] telegram-desktop: build with ffmpeg_6
Date: Sun, 03 Nov 2024 22:45:34 +0000
Message-ID: <353524.patch.b9b235819823@nixpkgs.nixlore.dev>
In-Reply-To: <353524@nixpkgs.nixlore.dev>
References: <353524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353524/commits/b9b235819823498ef220c17b5281bdcbc11c88c9
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../telegram/telegram-desktop/unwrapped.nix                   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index 7d63f51aef06..5c3a00b8c372 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -16,7 +16,7 @@
   kcoreaddons,
   lz4,
   xxHash,
-  ffmpeg,
+  ffmpeg_6,
   protobuf,
   openalSoft,
   minizip,
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
       qtsvg
       lz4
       xxHash
-      ffmpeg
+      ffmpeg_6
       openalSoft
       minizip
       libopus
