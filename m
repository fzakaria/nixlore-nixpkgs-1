From: "algoatson" <142265437+algoatson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtox ffmpeg version fix
Date: Mon, 09 Dec 2024 04:47:09 +0000
Message-ID: <363456.patch.1b6077f96cbf@nixpkgs.nixlore.dev>
In-Reply-To: <363456@nixpkgs.nixlore.dev>
References: <363456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363456/commits/1b6077f96cbf644471a8584bf68d0d405f93fdb3
X-GitHub-Login: algoatson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qtox does not support ffmpeg v7 fixes it to v6.
---
 .../networking/instant-messengers/qtox/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/qtox/default.nix b/pkgs/applications/networking/instant-messengers/qtox/default.nix
index 84b24dab2de7..a49bb61d7181 100644
--- a/pkgs/applications/networking/instant-messengers/qtox/default.nix
+++ b/pkgs/applications/networking/instant-messengers/qtox/default.nix
@@ -12,7 +12,7 @@
 , qtbase
 , qtsvg
 , qttools
-, ffmpeg
+, ffmpeg_6
 , filter-audio
 , libexif
 , libsodium
@@ -43,7 +43,7 @@ mkDerivation rec {
     libXScrnSaver
     qtbase
     qtsvg
-    ffmpeg
+    ffmpeg_6
     filter-audio
     libexif
     libopus
