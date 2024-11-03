From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neatvnc: revert to ffmpeg 6
Date: Sun, 03 Nov 2024 13:01:33 +0000
Message-ID: <353364.patch.aa1b56cfdefb@nixpkgs.nixlore.dev>
In-Reply-To: <353364@nixpkgs.nixlore.dev>
References: <353364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353364/commits/aa1b56cfdefb813354cec6368e927a393964585e
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regression from #337855
---
 pkgs/development/libraries/neatvnc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/neatvnc/default.nix b/pkgs/development/libraries/neatvnc/default.nix
index dbed519662fe..a2a428b54cc6 100644
--- a/pkgs/development/libraries/neatvnc/default.nix
+++ b/pkgs/development/libraries/neatvnc/default.nix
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
