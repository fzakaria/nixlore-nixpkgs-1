From: "Jonas Chevalier" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/science/misc/foldingathome/client.nix
Date: Thu, 18 Jan 2024 17:39:59 +0000
Message-ID: <281830.patch.c29cd49821ea@nixpkgs.nixlore.dev>
In-Reply-To: <281830@nixpkgs.nixlore.dev>
References: <281830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281830/commits/c29cd49821ea78ca7017e5b2b44a9b3665c60721
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/applications/science/misc/foldingathome/client.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/science/misc/foldingathome/client.nix b/pkgs/applications/science/misc/foldingathome/client.nix
index 72d6b7b1a9f9..108dcc284ea9 100644
--- a/pkgs/applications/science/misc/foldingathome/client.nix
+++ b/pkgs/applications/science/misc/foldingathome/client.nix
@@ -49,7 +49,6 @@ let
 
       cp fah-client $out/bin/fah-client
 
-      mkdir -p $out/share/applications
       cp install/lin/fah-client.desktop.in $out/share/applications/fah-client.desktop
       sed \
         -e "s|Icon=.*|Icon=$out/share/feh-client/images/fahlogo.png|g" \
