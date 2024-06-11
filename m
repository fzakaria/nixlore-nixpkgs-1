From: "Ian Holloway" <ian.m.holloway@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update default.nix
Date: Tue, 11 Jun 2024 01:49:15 +0000
Message-ID: <318941.patch.b3621e587aa0@nixpkgs.nixlore.dev>
In-Reply-To: <318941@nixpkgs.nixlore.dev>
References: <318941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318941/commits/b3621e587aa0ec4932f9851ecd895c08823563fe
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/badlion-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/badlion-client/default.nix b/pkgs/games/badlion-client/default.nix
index a162f7e37f78..e889d2d27e6c 100644
--- a/pkgs/games/badlion-client/default.nix
+++ b/pkgs/games/badlion-client/default.nix
@@ -2,11 +2,11 @@
 
 let
   pname = "badlion-client";
-  version = "3.15.0";
+  version = "4.3.0";
 
   src = fetchurl {
     url = "https://client-updates-cdn77.badlion.net/BadlionClient";
-    hash = "sha256-HqMgY9+Xnp4uSTWr//REZGv3p7ivwLX97vxGD5wqu9E=";
+    hash = "sha256-9elNLSqCO21m1T2D+WABKotD9FfW3FrcOxbnPdyVd+w=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
