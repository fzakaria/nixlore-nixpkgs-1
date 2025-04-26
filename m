From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mpvScripts.eisa01.simplebookmark: fix missing brakets
Date: Sat, 26 Apr 2025 14:10:09 +0000
Message-ID: <402041.patch.ffc96e2f2df0@nixpkgs.nixlore.dev>
In-Reply-To: <402041@nixpkgs.nixlore.dev>
References: <402041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402041/commits/ffc96e2f2df0b57f9e5ef8de0d7f069348c8e03b
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/eisa01.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mpv/scripts/eisa01.nix b/pkgs/applications/video/mpv/scripts/eisa01.nix
index 27035f58687c..e09e350ac38a 100644
--- a/pkgs/applications/video/mpv/scripts/eisa01.nix
+++ b/pkgs/applications/video/mpv/scripts/eisa01.nix
@@ -59,8 +59,9 @@ lib.recurseIntoAttrs (
       meta = {
         description = "Simple bookmarks script based on assigning keys";
         maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
+      };
     };
-    
+
     simplehistory = {
       scriptPath = "scripts/SimpleHistory.lua";
       meta = {
