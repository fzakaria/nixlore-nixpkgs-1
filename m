From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] telegram-desktop.tg_owt: 0-unstable-2026-11-11 -> 0-unstable-2026-12-09
Date: Mon, 30 Nov 2026 02:27:40 +0000
Message-ID: <595331.patch.2526a09cd01a@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331/commits/2526a09cd01a94e7f72ae72e3d016c77b2452c5e
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Sol)
---
 .../telegram/telegram-desktop/tg_owt.nix               | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
index c1b7fb3d1a6c..4a0d6370717b 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
@@ -6,12 +6,12 @@
   cmake,
   ninja,
   python3,
+  dav1d,
   libjpeg,
   openssl,
   libopus,
   ffmpeg,
   openh264,
-  crc32c,
   libvpx,
   libx11,
   libxtst,
@@ -33,13 +33,13 @@
 
 stdenv.mkDerivation {
   pname = "tg_owt";
-  version = "0-unstable-2026-11-11";
+  version = "0-unstable-2026-12-09";
 
   src = fetchFromGitHub {
     owner = "desktop-app";
     repo = "tg_owt";
-    rev = "c309069c2e70e2e149d600f72e86c37bb1f8b492";
-    hash = "sha256-uh0H9HVUuS8Lu1KQWgqSXEdcU2Rzs6beByJ14A7nOEg=";
+    rev = "b0f60203a4348eb4062346a18276170a499f9234";
+    hash = "sha256-5Br3actWZQGU/CRjB41oi7piGkJpUqspjk3Rrw73FjY=";
     fetchSubmodules = true;
   };
 
@@ -64,12 +64,12 @@ stdenv.mkDerivation {
   ];
 
   propagatedBuildInputs = [
+    dav1d
     libjpeg
     openssl
     libopus
     ffmpeg
     openh264
-    crc32c
     libvpx
     abseil-cpp
   ]
