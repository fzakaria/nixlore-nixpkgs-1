From: =?utf-8?q?Markus_L=C3=A4ll?= <markus.l2ll@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] Update pkgs/by-name/si/simplex-chat/package.nix
Date: Sun, 10 Dec 2023 01:04:55 +0000
Message-ID: <273238.patch.71fbc45c4559@nixpkgs.nixlore.dev>
In-Reply-To: <273238@nixpkgs.nixlore.dev>
References: <273238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273238/commits/71fbc45c4559d4e653fadbd41ebb4e60bb629597
X-GitHub-Login: eyeinsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: nix-julia <149073815+nix-julia@users.noreply.github.com>
---
 pkgs/by-name/si/simplex-chat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/simplex-chat/package.nix b/pkgs/by-name/si/simplex-chat/package.nix
index 199bace15c37..07672c9ab24a 100644
--- a/pkgs/by-name/si/simplex-chat/package.nix
+++ b/pkgs/by-name/si/simplex-chat/package.nix
@@ -3,7 +3,7 @@
 let
   name = "simplex-chat";
   compiler = "ghc96";
-  hlib = pkgs.haskell.lib;
+  hlib = haskell.lib;
 
   # helper to add git repo from simplex-chat org
   simplexGit = name: rev: sha: fetchFromGitHub {
