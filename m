From: "Calliope" <30454698+c4lliope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Rephrase versioning requirements on OBS
Date: Sat, 06 Jan 2024 02:08:58 +0000
Message-ID: <279056.patch.92d2bb7c4fcb@nixpkgs.nixlore.dev>
In-Reply-To: <279056@nixpkgs.nixlore.dev>
References: <279056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279056/commits/92d2bb7c4fcbc03dd869a1efda91cd7015214e0a
X-GitHub-Login: c4lliope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on description in: https://github.com/obsproject/obs-websocket

> obs-websocket is now included by default with OBS Studio 28.0.0 and above. As such, there should be no need to download obs-websocket if you have OBS Studio > 28.0.0.
---
 pkgs/applications/video/obs-studio/plugins/obs-websocket.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-websocket.nix b/pkgs/applications/video/obs-studio/plugins/obs-websocket.nix
index a9bdff2e30c7..73bc591f50f1 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-websocket.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-websocket.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    description = "Legacy websocket 4.9.1 protocol support for OBS Studio 28 or above";
+    description = "Legacy websocket 4.9.1 protocol support for OBS Studio < 28";
     homepage = "https://github.com/obsproject/obs-websocket";
     maintainers = with maintainers; [ flexiondotorg ];
     license = licenses.gpl2Plus;
