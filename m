From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] kdePackages.marknote: remove duplicate dependency
Date: Fri, 24 May 2024 20:30:18 +0000
Message-ID: <314371.patch.1758e909a408@nixpkgs.nixlore.dev>
In-Reply-To: <314371@nixpkgs.nixlore.dev>
References: <314371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314371/commits/1758e909a40884b7acbee784accd62d3c46bbdc3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/misc/marknote/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/kde/misc/marknote/default.nix b/pkgs/kde/misc/marknote/default.nix
index b006ab1276c3..0f676c6fb07e 100644
--- a/pkgs/kde/misc/marknote/default.nix
+++ b/pkgs/kde/misc/marknote/default.nix
@@ -2,7 +2,6 @@
   lib,
   mkKdeDerivation,
   fetchurl,
-  kcrash,
   qtdeclarative,
   qtsvg,
   qtwayland,
@@ -18,7 +17,6 @@ mkKdeDerivation rec {
   };
 
   extraBuildInputs = [
-    kcrash
     qtdeclarative
     qtsvg
     qtwayland
