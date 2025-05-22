From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.twitch-chat: 0-unstable-2025-03-30 -> 0-unstable-2025-05-15
Date: Thu, 22 May 2025 06:47:48 +0000
Message-ID: <409656.patch.190dd34881c6@nixpkgs.nixlore.dev>
In-Reply-To: <409656@nixpkgs.nixlore.dev>
References: <409656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409656/commits/190dd34881c6a47468e1e9f89366154af37c37a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/twitch-chat.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/twitch-chat.nix b/pkgs/applications/video/mpv/scripts/twitch-chat.nix
index bf6eab70d187..038a85ceaf45 100644
--- a/pkgs/applications/video/mpv/scripts/twitch-chat.nix
+++ b/pkgs/applications/video/mpv/scripts/twitch-chat.nix
@@ -7,13 +7,13 @@
 }:
 buildLua {
   pname = "twitch-chat";
-  version = "0-unstable-2025-03-30";
+  version = "0-unstable-2025-05-15";
 
   src = fetchFromGitHub {
     owner = "CrendKing";
     repo = "mpv-twitch-chat";
-    rev = "97c94ae58b4a898067b9c63c477716280327d8e1";
-    hash = "sha256-KjlzVuj47zos2RQHbveijsyJoN2f7VGBboWolISom7M=";
+    rev = "4d88ac12c843da0e916b0ed1df4d087a3418501b";
+    hash = "sha256-owU0F976K4CX0kKYoRbdtz/sqCvd8kw2LqItEgY25gE=";
 
     postFetch = "rm $out/screenshot.webp";
   };
