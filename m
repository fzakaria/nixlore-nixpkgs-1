From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neatvnc: build with ffmpeg_6
Date: Sun, 03 Nov 2024 13:02:20 +0000
Message-ID: <353365.patch.46bbb42db43b@nixpkgs.nixlore.dev>
In-Reply-To: <353365@nixpkgs.nixlore.dev>
References: <353365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353365/commits/46bbb42db43bb2362b884ecf004890e36bf7a122
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neatvnc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neatvnc/package.nix b/pkgs/by-name/ne/neatvnc/package.nix
index dbed519662fe..a2a428b54cc6 100644
--- a/pkgs/by-name/ne/neatvnc/package.nix
+++ b/pkgs/by-name/ne/neatvnc/package.nix
@@ -5,7 +5,7 @@
 , ninja
 , pkg-config
 , aml
-, ffmpeg
+, ffmpeg_6
 , gnutls
 , libjpeg_turbo
 , mesa
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     aml
-    ffmpeg
+    ffmpeg_6
     gnutls
     libjpeg_turbo
     mesa
