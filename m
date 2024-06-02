From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.optrcdmaeAT: fixed build
Date: Sun, 02 Jun 2024 11:26:31 +0000
Message-ID: <316646.patch.594c902f225e@nixpkgs.nixlore.dev>
In-Reply-To: <316646@nixpkgs.nixlore.dev>
References: <316646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316646/commits/594c902f225e2ad708ccc433d8a5e22e6ea8f3b9
X-GitHub-Login: b-rodrigues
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
