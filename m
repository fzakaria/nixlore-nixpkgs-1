From: "Valentino" <65391343+luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] mpvScripts.eisa01.simplebookmark: init at 0-unstable-2023-09-22 (#402041)
Date: Mon, 21 Apr 2025 05:19:19 +0000
Message-ID: <400460.patch.488d37d95bb5@nixpkgs.nixlore.dev>
In-Reply-To: <400460@nixpkgs.nixlore.dev>
References: <400460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400460/commits/488d37d95bb5de4ad38cbd647e792574b7147800
X-GitHub-Login: armadilloT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/eisa01.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/video/mpv/scripts/eisa01.nix b/pkgs/applications/video/mpv/scripts/eisa01.nix
index 76567b8f5126..e09e350ac38a 100644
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
     simplehistory = {
       scriptPath = "scripts/SimpleHistory.lua";
       meta = {
