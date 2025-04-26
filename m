From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.eisa01.undredo: init at 0-unstable-2023-11-25
Date: Sat, 26 Apr 2025 02:28:25 +0000
Message-ID: <401930.patch.5566dbde4cb1@nixpkgs.nixlore.dev>
In-Reply-To: <401930@nixpkgs.nixlore.dev>
References: <401930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401930/commits/5566dbde4cb1adced4eb5b9ee9b1025870baab2b
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/eisa01.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/video/mpv/scripts/eisa01.nix b/pkgs/applications/video/mpv/scripts/eisa01.nix
index 38e6e4f50567..22af3a6cd51f 100644
--- a/pkgs/applications/video/mpv/scripts/eisa01.nix
+++ b/pkgs/applications/video/mpv/scripts/eisa01.nix
@@ -61,5 +61,13 @@ lib.recurseIntoAttrs (
         maintainers = with lib.maintainers; [ iynaix ];
       };
     };
+
+    undoredo = {
+      scriptPath = "scripts/UndoRedo.lua";
+      meta = {
+        description = "Undo / redo any accidental time jumps";
+        maintainers = with lib.maintainers; [ iynaix ];
+      };
+    };
   }
 )
