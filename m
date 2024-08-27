From: "diniamo" <diniamo53@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] obsidian: add meta.mainProgram
Date: Tue, 27 Aug 2024 20:35:26 +0000
Message-ID: <337794.patch.8992b4b4573f@nixpkgs.nixlore.dev>
In-Reply-To: <337794@nixpkgs.nixlore.dev>
References: <337794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337794/commits/8992b4b4573f299ed1f66792e43923ce6877f04f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 09e008349fc8bfd8044680c634bbaff0fb46f987)
---
 pkgs/applications/misc/obsidian/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
index 0523c0be1ba1..7fa1a1b62d58 100644
--- a/pkgs/applications/misc/obsidian/default.nix
+++ b/pkgs/applications/misc/obsidian/default.nix
@@ -19,6 +19,7 @@ let
     description = "A powerful knowledge base that works on top of a local folder of plain text Markdown files";
     homepage = "https://obsidian.md";
     downloadPage = "https://github.com/obsidianmd/obsidian-releases/releases";
+    mainProgram = "obsidian";
     license = licenses.obsidian;
     maintainers = with maintainers; [ atila conradmearns zaninime qbit kashw2 w-lfchen ];
   };
