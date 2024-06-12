From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] rPackages.optrcdmaeAT: fixed build
Date: Wed, 12 Jun 2024 21:27:23 +0000
Message-ID: <319388.patch.594c902f225e@nixpkgs.nixlore.dev>
In-Reply-To: <319388@nixpkgs.nixlore.dev>
References: <319388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319388/commits/594c902f225e2ad708ccc433d8a5e22e6ea8f3b9
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 2b2d0ce17d26..177daffcf473 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -859,6 +859,7 @@ let
     "OligoSpecificitySystem"
     "onemap"
     "optbdmaeAT"
+    "optrcdmaeAT"
     "paleoMAS"
     "pbatR"
     "PBSadmb"
