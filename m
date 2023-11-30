From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cartridges: add meta.mainProgram
Date: Thu, 30 Nov 2023 07:26:11 +0000
Message-ID: <271129.patch.d3febf16ed54@nixpkgs.nixlore.dev>
In-Reply-To: <271129@nixpkgs.nixlore.dev>
References: <271129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271129/commits/d3febf16ed54c87505999f321b288c6701a60832
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cartridges/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/cartridges/default.nix b/pkgs/applications/misc/cartridges/default.nix
index a052d16b84f5..a6ffb29aa486 100644
--- a/pkgs/applications/misc/cartridges/default.nix
+++ b/pkgs/applications/misc/cartridges/default.nix
@@ -56,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = with lib; {
+    mainProgram = "cartridges";
     description = "A GTK4 + Libadwaita game launcher";
     longDescription = ''
       A simple game launcher for all of your games.
