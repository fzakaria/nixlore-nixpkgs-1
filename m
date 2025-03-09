From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ventoy: add johnrtitor as maintainer
Date: Sun, 09 Mar 2025 18:35:46 +0000
Message-ID: <388500.patch.388c49fb4600@nixpkgs.nixlore.dev>
In-Reply-To: <388500@nixpkgs.nixlore.dev>
References: <388500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388500/commits/388c49fb46009d3146844cb721dd92f6121ead06
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me adopt this, will try to maintain this in my free time :)

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/by-name/ve/ventoy/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/ventoy/package.nix b/pkgs/by-name/ve/ventoy/package.nix
index bbfaeaf2b0e4..af5c8f3f95c6 100644
--- a/pkgs/by-name/ve/ventoy/package.nix
+++ b/pkgs/by-name/ve/ventoy/package.nix
@@ -215,7 +215,9 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://www.ventoy.net/doc_news.html";
     license = lib.licenses.gpl3Plus;
     mainProgram = "ventoy";
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [
+      johnrtitor
+    ];
     platforms = [
       "x86_64-linux"
       "i686-linux"
