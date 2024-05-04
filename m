From: "purrpurr" <142632643+purrpurrn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Give the user more info about the licensing
Date: Sat, 04 May 2024 16:02:43 +0000
Message-ID: <309061.patch.6bbb12cd8735@nixpkgs.nixlore.dev>
In-Reply-To: <309061@nixpkgs.nixlore.dev>
References: <309061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309061/commits/6bbb12cd8735a0a367ad7fa009a94cda6d10c23f
X-GitHub-Login: purrpurrn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: nicoo <nicoo@mur.at>
---
 pkgs/applications/video/mpv/scripts/evafast.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mpv/scripts/evafast.nix b/pkgs/applications/video/mpv/scripts/evafast.nix
index d6178ec63c14..8ba1109ff2d5 100644
--- a/pkgs/applications/video/mpv/scripts/evafast.nix
+++ b/pkgs/applications/video/mpv/scripts/evafast.nix
@@ -21,7 +21,7 @@ buildLua {
   meta = with lib; {
     description = "Seeking and hybrid fastforwarding like VHS";
     homepage = "https://github.com/po5/evafast";
-    license = licenses.unfree; # no explicit licensing information available
+    license = licenses.unfree; # no license; see https://github.com/po5/evafast/issues/15
     maintainers = with lib.maintainers; [ purrpurrn ];
   };
 }
