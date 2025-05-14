From: "samhatter" <sammyvincent2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plex-desktop: making icon desktop entry generic reference
Date: Wed, 14 May 2025 20:11:35 +0000
Message-ID: <407151.patch.75446c7cc8c4@nixpkgs.nixlore.dev>
In-Reply-To: <407151@nixpkgs.nixlore.dev>
References: <407151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407151/commits/75446c7cc8c4fff5e9d274973fac92bcc0177040
X-GitHub-Login: samhatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plex-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
index aa415c458fb5..a3a12c8e3598 100644
--- a/pkgs/by-name/pl/plex-desktop/package.nix
+++ b/pkgs/by-name/pl/plex-desktop/package.nix
@@ -45,7 +45,7 @@ let
     name = "plex-desktop";
     desktopName = "Plex";
     exec = "plex-desktop";
-    icon = "${plex-desktop}/meta/gui/icon.png";
+    icon = "plex-desktop";
     terminal = false;
     categories = [ "AudioVideo" ];
     startupWMClass = "Plex";
