From: "Manu [tennox]" <tennox+git@txlab.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] neo-cowsay: set meta.mainProgram
Date: Tue, 19 Mar 2024 15:34:15 +0000
Message-ID: <297206.patch.b2e9cbfa9dfc@nixpkgs.nixlore.dev>
In-Reply-To: <297206@nixpkgs.nixlore.dev>
References: <297206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297206/commits/b2e9cbfa9dfc56f1310a5b884cbead6ee7a6b978
X-GitHub-Login: tennox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows to run:

`nix run nixpkgs#neo-cowsay moooo`
---
 pkgs/tools/misc/neo-cowsay/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/neo-cowsay/default.nix b/pkgs/tools/misc/neo-cowsay/default.nix
index e6b675e4d36f..01dbee42bd51 100644
--- a/pkgs/tools/misc/neo-cowsay/default.nix
+++ b/pkgs/tools/misc/neo-cowsay/default.nix
@@ -24,5 +24,7 @@ buildGoModule rec {
     homepage = "https://github.com/Code-Hex/Neo-cowsay";
     license = with licenses; [ artistic1 /* or */ gpl3 ];
     maintainers = with maintainers; [ Br1ght0ne ];
+
+    mainProgram = "cowsay";
   };
 }
