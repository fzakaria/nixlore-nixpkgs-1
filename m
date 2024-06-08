From: "Erik Scholz" <Green-Sky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.manga-reader: fix homepage link
Date: Sat, 08 Jun 2024 12:13:48 +0000
Message-ID: <318261.patch.bf1649e7f7dc@nixpkgs.nixlore.dev>
In-Reply-To: <318261@nixpkgs.nixlore.dev>
References: <318261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318261/commits/bf1649e7f7dc54f5244b9f5f641369e1827496c5
X-GitHub-Login: Green-Sky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/manga-reader.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mpv/scripts/manga-reader.nix b/pkgs/applications/video/mpv/scripts/manga-reader.nix
index 9a9621cb34d0..4d8007d98d8d 100644
--- a/pkgs/applications/video/mpv/scripts/manga-reader.nix
+++ b/pkgs/applications/video/mpv/scripts/manga-reader.nix
@@ -22,7 +22,7 @@ buildLua rec {
     longDescription = ''
       mpv-manga-reader is a script aimed at making mpv a usable manga reader.
     '';
-    homepage = "https://github.com//mpv-manga-reader";
+    homepage = "https://github.com/Dudemanguy/mpv-manga-reader";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ idlip ];
   };
