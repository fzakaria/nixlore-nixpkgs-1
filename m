From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ranger: remove magnetophon as asked
Date: Sun, 29 Dec 2024 13:58:09 +0000
Message-ID: <369127.patch.e18661e6111b@nixpkgs.nixlore.dev>
In-Reply-To: <369127@nixpkgs.nixlore.dev>
References: <369127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369127/commits/e18661e6111b3993ef6e7b585d62e68d3d703c5c
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/ra/ranger/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
index ee29fda9b2e0..5017bbd26ac2 100644
--- a/pkgs/by-name/ra/ranger/package.nix
+++ b/pkgs/by-name/ra/ranger/package.nix
@@ -78,7 +78,6 @@ python3Packages.buildPythonApplication rec {
     maintainers = with lib.maintainers; [
       toonn
       lucasew
-      magnetophon
     ];
     mainProgram = "ranger";
   };
