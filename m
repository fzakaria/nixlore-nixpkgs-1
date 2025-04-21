From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] mpvScripts.eisa01.undoredo: init at 0-unstable-2023-11-25 (#401930)
Date: Mon, 21 Apr 2025 05:19:15 +0000
Message-ID: <400460.patch.ea517c04f2fd@nixpkgs.nixlore.dev>
In-Reply-To: <400460@nixpkgs.nixlore.dev>
References: <400460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400460/commits/ea517c04f2fd39382057616b0cadfe979b70626f
X-GitHub-Login: armadilloT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/eisa01.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/video/mpv/scripts/eisa01.nix b/pkgs/applications/video/mpv/scripts/eisa01.nix
index cdf0501f88f7..76567b8f5126 100644
--- a/pkgs/applications/video/mpv/scripts/eisa01.nix
+++ b/pkgs/applications/video/mpv/scripts/eisa01.nix
@@ -69,5 +69,13 @@ lib.recurseIntoAttrs (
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
