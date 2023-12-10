From: =?utf-8?q?Markus_L=C3=A4ll?= <markus.l2ll@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] Update pkgs/by-name/si/simplex-chat/package.nix
Date: Sun, 10 Dec 2023 01:04:50 +0000
Message-ID: <273238.patch.6d23754ef175@nixpkgs.nixlore.dev>
In-Reply-To: <273238@nixpkgs.nixlore.dev>
References: <273238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273238/commits/6d23754ef17540b54992d5d695046e3f52ff4271
X-GitHub-Login: eyeinsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: nix-julia <149073815+nix-julia@users.noreply.github.com>
---
 pkgs/by-name/si/simplex-chat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/simplex-chat/package.nix b/pkgs/by-name/si/simplex-chat/package.nix
index 7236a4f64ca9..52e92f28e260 100644
--- a/pkgs/by-name/si/simplex-chat/package.nix
+++ b/pkgs/by-name/si/simplex-chat/package.nix
@@ -51,7 +51,7 @@ let
     simplex-chat = self.callCabal2nix name git_simplex-chat {};
   };
 
-  hp = pkgs.haskell.packages."${compiler}".extend haskellOverrides;
+  hp = haskell.packages."${compiler}".extend haskellOverrides;
 
   meta = {
     mainProgram = "simplex-chat";
