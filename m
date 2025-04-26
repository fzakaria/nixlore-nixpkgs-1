From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mpvScripts.eisa01.simplebookmark: init at 0-unstable-2023-09-22
Date: Sat, 26 Apr 2025 14:10:07 +0000
Message-ID: <402041.patch.906956d3fcae@nixpkgs.nixlore.dev>
In-Reply-To: <402041@nixpkgs.nixlore.dev>
References: <402041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402041/commits/906956d3fcae9a5e7932b299c42ffb0bd8ae6dad
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/eisa01.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/video/mpv/scripts/eisa01.nix b/pkgs/applications/video/mpv/scripts/eisa01.nix
index 38e6e4f50567..2d3e1896207c 100644
--- a/pkgs/applications/video/mpv/scripts/eisa01.nix
+++ b/pkgs/applications/video/mpv/scripts/eisa01.nix
@@ -54,6 +54,14 @@ lib.recurseIntoAttrs (
       };
     };
 
+    simplebookmark = {
+      scriptPath = "scripts/SimpleBookmark.lua";
+      meta = {
+        description = "Simple bookmarks script based on assigning keys";
+        maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
+      };
+    };
+
     smartskip = {
       scriptPath = "scripts/SmartSkip.lua";
       meta = {
