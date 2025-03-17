From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] defold: remove Game from desktop category
Date: Mon, 17 Mar 2025 22:56:00 +0000
Message-ID: <390803.patch.1e90876f177f@nixpkgs.nixlore.dev>
In-Reply-To: <390803@nixpkgs.nixlore.dev>
References: <390803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390803/commits/1e90876f177f4878dcc8462ebe577ddab19b3f64
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/defold/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/de/defold/package.nix b/pkgs/by-name/de/defold/package.nix
index c20362eed776..093008058d89 100644
--- a/pkgs/by-name/de/defold/package.nix
+++ b/pkgs/by-name/de/defold/package.nix
@@ -22,7 +22,6 @@ let
     type = "Application";
     startupWMClass = "com.defold.editor.Start";
     categories = [
-      "Game"
       "Development"
       "IDE"
     ];
