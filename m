From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] teams: Fix invalid string escape
Date: Fri, 20 Dec 2024 19:55:37 +0000
Message-ID: <366919.patch.672a41f64a89@nixpkgs.nixlore.dev>
In-Reply-To: <366919@nixpkgs.nixlore.dev>
References: <366919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366919/commits/672a41f64a89c90f3b538d99d24b5a6f52e066c2
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f9698477df7760f90f40d62a8185abf9da6e58f2)
---
 pkgs/by-name/te/teams/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/teams/package.nix b/pkgs/by-name/te/teams/package.nix
index b1f8771a431d..6e52f351c704 100644
--- a/pkgs/by-name/te/teams/package.nix
+++ b/pkgs/by-name/te/teams/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation {
     zcat < Teams_osx_app.pkg/Payload | cpio -i
   '';
 
-  sourceRoot = "Microsoft\ Teams.app";
+  sourceRoot = "Microsoft\\ Teams.app";
   dontPatch = true;
   dontConfigure = true;
   dontBuild = true;
