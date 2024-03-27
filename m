From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] graphicsmagick: 1.3.39 -> 1.3.43
Date: Wed, 27 Mar 2024 03:07:41 +0000
Message-ID: <299388.patch.f731dc0ad3cd@nixpkgs.nixlore.dev>
In-Reply-To: <299388@nixpkgs.nixlore.dev>
References: <299388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299388/commits/f731dc0ad3cd54475f1f3eb5702b4cf0818db8d6
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: R. Ryantm <ryantm-bot@ryantm.com>
(cherry picked from commit 08d1d8496cafebdbc3bdd002cea287d6f25696d8)
---
 pkgs/by-name/gr/graphicsmagick/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/graphicsmagick/package.nix b/pkgs/by-name/gr/graphicsmagick/package.nix
index d19701d4f31a..bc9eb9c26383 100644
--- a/pkgs/by-name/gr/graphicsmagick/package.nix
+++ b/pkgs/by-name/gr/graphicsmagick/package.nix
@@ -24,11 +24,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "graphicsmagick";
-  version = "1.3.39";
+  version = "1.3.43";
 
   src = fetchurl {
     url = "mirror://sourceforge/graphicsmagick/GraphicsMagick-${finalAttrs.version}.tar.xz";
-    hash = "sha256-SE/M/Ssvr2wrqRUUaezlByvLkbpO1z517T2ORsdZ1Vc=";
+    hash = "sha256-K4hYBzLNfkCdniLGEWI4vvSuBvzaEUUb8z0ln5y/OZ8=";
   };
 
   outputs = [ "out" "man" ];
