From: "fzdslr-nw" <fzdslr@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] jami: webrtc-audio-processing -> webrtc-audio-processing_0_3
Date: Tue, 29 Apr 2025 10:01:49 +0000
Message-ID: <402787.patch.7f4a6663c885@nixpkgs.nixlore.dev>
In-Reply-To: <402787@nixpkgs.nixlore.dev>
References: <402787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402787/commits/7f4a6663c885f5e57e76b4caa1d8cc7abfac1421
X-GitHub-Login: FZDSLR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/jami/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/jami/default.nix b/pkgs/applications/networking/instant-messengers/jami/default.nix
index 01b661171aca..5524ed9fcf0e 100644
--- a/pkgs/applications/networking/instant-messengers/jami/default.nix
+++ b/pkgs/applications/networking/instant-messengers/jami/default.nix
@@ -30,7 +30,7 @@
   secp256k1,
   speex,
   udev,
-  webrtc-audio-processing,
+  webrtc-audio-processing_0_3,
   yaml-cpp,
   zlib,
 
@@ -220,7 +220,7 @@ stdenv.mkDerivation rec {
       secp256k1
       speex
       udev
-      webrtc-audio-processing
+      webrtc-audio-processing_0_3
       yaml-cpp
       zlib
     ];
