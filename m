From: "Morgenkaff" <mail@morgenkaff.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Update pkgs/applications/office/nanonote/default.nix
Date: Sat, 20 Jan 2024 11:21:35 +0000
Message-ID: <282307.patch.23f948129e9b@nixpkgs.nixlore.dev>
In-Reply-To: <282307@nixpkgs.nixlore.dev>
References: <282307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282307/commits/23f948129e9b1731167131ea77467cfc841ed2fa
X-GitHub-Login: Morgenkaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

platforms = lib.platforms.all is implicit. No need to declare.

Co-authored-by: Janik <80165193+Janik-Haag@users.noreply.github.com>
---
 pkgs/applications/office/nanonote/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/office/nanonote/default.nix b/pkgs/applications/office/nanonote/default.nix
index b9acb6d9ce02..67b3421d6414 100644
--- a/pkgs/applications/office/nanonote/default.nix
+++ b/pkgs/applications/office/nanonote/default.nix
@@ -45,6 +45,5 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/agateau/nanonote";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ morgenkaff ];
-    platforms = lib.platforms.all;
   };
 })
