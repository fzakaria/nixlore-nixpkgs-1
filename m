From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.oxygen-icons: 6.0.0 -> 6.1.0
Date: Fri, 01 Nov 2024 15:49:07 +0000
Message-ID: <352903.patch.4769a34dacd2@nixpkgs.nixlore.dev>
In-Reply-To: <352903@nixpkgs.nixlore.dev>
References: <352903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352903/commits/4769a34dacd2c357a80856cd62d3184dd40d75ae
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/KDE/oxygen-icons/compare/v6.0.0...v6.1.0
---
 pkgs/kde/misc/oxygen-icons/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/misc/oxygen-icons/default.nix b/pkgs/kde/misc/oxygen-icons/default.nix
index b556bd989e2c..02e1e278edbb 100644
--- a/pkgs/kde/misc/oxygen-icons/default.nix
+++ b/pkgs/kde/misc/oxygen-icons/default.nix
@@ -5,11 +5,11 @@
 }:
 mkKdeDerivation rec {
   pname = "oxygen-icons";
-  version = "6.0.0";
+  version = "6.1.0";
 
   src = fetchurl {
     url = "mirror://kde/stable/oxygen-icons/oxygen-icons-${version}.tar.xz";
-    hash = "sha256-KOwYKHXcwV2SePRc7RECaqOSR28fRUhxueLINwCOV3Q=";
+    hash = "sha256-FsqXEHnFBnxFB8q/G2GdyH3Wsyb9XC3Z9dQ4EPIXTWg=";
   };
 
   dontStrip = true;
