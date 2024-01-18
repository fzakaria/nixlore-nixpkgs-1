From: "Jonas Chevalier" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/applications/science/misc/foldingathome/client.nix
Date: Thu, 18 Jan 2024 17:39:58 +0000
Message-ID: <281830.patch.30ccff30408e@nixpkgs.nixlore.dev>
In-Reply-To: <281830@nixpkgs.nixlore.dev>
References: <281830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281830/commits/30ccff30408ecc491287e9315e5719d0491d585c
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/applications/science/misc/foldingathome/client.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/misc/foldingathome/client.nix b/pkgs/applications/science/misc/foldingathome/client.nix
index 2a1fa25f2c37..72d6b7b1a9f9 100644
--- a/pkgs/applications/science/misc/foldingathome/client.nix
+++ b/pkgs/applications/science/misc/foldingathome/client.nix
@@ -45,7 +45,7 @@ let
     installPhase = ''
       runHook preInstall
 
-      mkdir -p $out/{bin,share/feh-client}
+      mkdir -p $out/{bin,share/applications}
 
       cp fah-client $out/bin/fah-client
 
