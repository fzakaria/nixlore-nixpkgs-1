From: "Raphael Robatsch" <raphael-git@tapesoftware.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chroma: set meta.mainProgram
Date: Thu, 14 Dec 2023 12:27:44 +0000
Message-ID: <274210.patch.befff06538a6@nixpkgs.nixlore.dev>
In-Reply-To: <274210@nixpkgs.nixlore.dev>
References: <274210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274210/commits/befff06538a666ced5694819f7f6e9b39e0f4e7b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6c0a0318dc632ed475d4cbb08de3b11190bd0233)
---
 pkgs/tools/text/chroma/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/text/chroma/default.nix b/pkgs/tools/text/chroma/default.nix
index af5241de7a05..2b59831529db 100644
--- a/pkgs/tools/text/chroma/default.nix
+++ b/pkgs/tools/text/chroma/default.nix
@@ -33,5 +33,6 @@ buildGoModule rec {
     description = "A general purpose syntax highlighter in pure Go";
     license = licenses.mit;
     maintainers = [ maintainers.sternenseemann ];
+    mainProgram = "chroma";
   };
 }
