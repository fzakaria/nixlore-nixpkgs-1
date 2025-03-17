From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] defold: less redundant description
Date: Mon, 17 Mar 2025 22:55:56 +0000
Message-ID: <390803.patch.569a792c54e2@nixpkgs.nixlore.dev>
In-Reply-To: <390803@nixpkgs.nixlore.dev>
References: <390803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390803/commits/569a792c54e26c8b5a4bafbf946f8cac42f64e87
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/defold/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/defold/package.nix b/pkgs/by-name/de/defold/package.nix
index 45761c9ae18e..d2c58298ed99 100644
--- a/pkgs/by-name/de/defold/package.nix
+++ b/pkgs/by-name/de/defold/package.nix
@@ -83,7 +83,7 @@ buildFHSEnv {
   runScript = "Defold";
 
   meta = with lib; {
-    description = "Defold is a completely free to use game engine for development of desktop, mobile and web games";
+    description = "Game engine for development of desktop, mobile and web games";
     homepage = "https://github.com/defold/defold";
     mainProgram = "Defold";
     license = with licenses; [ defold ];
