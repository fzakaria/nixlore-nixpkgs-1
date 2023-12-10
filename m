From: =?utf-8?q?Markus_L=C3=A4ll?= <markus.l2ll@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] fixup! Update pkgs/by-name/si/simplex-chat/package.nix
Date: Sun, 10 Dec 2023 01:04:53 +0000
Message-ID: <273238.patch.a1cae4299d9a@nixpkgs.nixlore.dev>
In-Reply-To: <273238@nixpkgs.nixlore.dev>
References: <273238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273238/commits/a1cae4299d9ae2abb74de6264066b838d76fa133
X-GitHub-Login: eyeinsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplex-chat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/simplex-chat/package.nix b/pkgs/by-name/si/simplex-chat/package.nix
index 6ca4de3025c0..f190e1428a70 100644
--- a/pkgs/by-name/si/simplex-chat/package.nix
+++ b/pkgs/by-name/si/simplex-chat/package.nix
@@ -1,4 +1,4 @@
-{ pkgs, lib, ... }:
+{ pkgs, lib, haskell, fetchFromGitHub, ... }:
 
 let
   name = "simplex-chat";
