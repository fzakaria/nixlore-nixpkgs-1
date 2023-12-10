From: =?utf-8?q?Markus_L=C3=A4ll?= <markus.l2ll@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] Update pkgs/by-name/si/simplex-chat/package.nix
Date: Sun, 10 Dec 2023 01:04:52 +0000
Message-ID: <273238.patch.8a26a5327888@nixpkgs.nixlore.dev>
In-Reply-To: <273238@nixpkgs.nixlore.dev>
References: <273238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273238/commits/8a26a532788892f85d45e4fc985b27cb823464c2
X-GitHub-Login: eyeinsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: nix-julia <149073815+nix-julia@users.noreply.github.com>
---
 pkgs/by-name/si/simplex-chat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/simplex-chat/package.nix b/pkgs/by-name/si/simplex-chat/package.nix
index edd08eab25e2..6ca4de3025c0 100644
--- a/pkgs/by-name/si/simplex-chat/package.nix
+++ b/pkgs/by-name/si/simplex-chat/package.nix
@@ -6,7 +6,7 @@ let
   hlib = pkgs.haskell.lib;
 
   # helper to add git repo from simplex-chat org
-  simplexGit = name: rev: sha: pkgs.fetchFromGitHub {
+  simplexGit = name: rev: sha: fetchFromGitHub {
     owner = "simplex-chat"; repo = name;
     rev = rev;
     sha256 = sha;
