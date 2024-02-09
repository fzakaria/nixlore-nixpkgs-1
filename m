From: "9R" <github@9-r.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/audio/gmpc/default.nix
Date: Fri, 09 Feb 2024 22:30:44 +0000
Message-ID: <287596.patch.4f9d00dc4c37@nixpkgs.nixlore.dev>
In-Reply-To: <287596@nixpkgs.nixlore.dev>
References: <287596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287596/commits/4f9d00dc4c37e4c54759c75099275655d1cc7f30
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 pkgs/applications/audio/gmpc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/gmpc/default.nix b/pkgs/applications/audio/gmpc/default.nix
index b0340bbdb438..5ca3fe45d33a 100644
--- a/pkgs/applications/audio/gmpc/default.nix
+++ b/pkgs/applications/audio/gmpc/default.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
       name = "gmpc";
       exec = "gmpc";
       icon = "gmpc";
-      comment = "GUI client for mpd.";
+      comment = "GUI client for mpd";
       desktopName = "gmpc";
       categories = [ "Audio" "AudioVideo" "GTK" ];
     })
