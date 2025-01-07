From: "h-banii" <h-banii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youtube-music: update startupWMClass
Date: Tue, 07 Jan 2025 04:46:42 +0000
Message-ID: <371682.patch.b5a8982744ed@nixpkgs.nixlore.dev>
In-Reply-To: <371682@nixpkgs.nixlore.dev>
References: <371682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371682/commits/b5a8982744ed115a92733db36d3442fe21746e1a
X-GitHub-Login: h-banii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/youtube-music/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
index 8f9deb27dd5e..c63a87b060c3 100644
--- a/pkgs/applications/audio/youtube-music/default.nix
+++ b/pkgs/applications/audio/youtube-music/default.nix
@@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
       exec = "youtube-music %u";
       icon = "youtube-music";
       desktopName = "YouTube Music";
-      startupWMClass = "YouTube Music";
+      startupWMClass = "com.github.th_ch.youtube_music";
       categories = [ "AudioVideo" ];
     })
   ];
