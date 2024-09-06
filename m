From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcsx2: 2.1.102 -> 2.1.127
Date: Fri, 06 Sep 2024 23:08:19 +0000
Message-ID: <340214.patch.89de09405f9f@nixpkgs.nixlore.dev>
In-Reply-To: <340214@nixpkgs.nixlore.dev>
References: <340214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340214/commits/89de09405f9f031a703bcca4cbce44bf0d5a5ce3
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcsx2/sources.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pc/pcsx2/sources.nix b/pkgs/by-name/pc/pcsx2/sources.nix
index 77441f29adc5..6483d98e77d2 100644
--- a/pkgs/by-name/pc/pcsx2/sources.nix
+++ b/pkgs/by-name/pc/pcsx2/sources.nix
@@ -9,14 +9,14 @@ let
   pcsx2 = let
     self = {
       pname = "pcsx2";
-      version = "2.1.102";
+      version = "2.1.127";
       src = fetchFromGitHub {
         pname = "pcsx2-source";
         inherit (self) version;
         owner = "PCSX2";
         repo = "pcsx2";
         rev = "v${self.version}";
-        hash = "sha256-OBxrdZVx6HbSFO6sc2D2HP6iYH3ZKDj+uEqM7cxZNm0=";
+        hash = "sha256-zvvrGxGjIQjSmo18BDG2J3+PoysXj8WxpwtrcXK8LH8=";
       };
     };
   in
@@ -27,14 +27,14 @@ let
   pcsx2_patches = let
     self = {
       pname = "pcsx2_patches";
-      version = "0-unstable-2024-08-12";
+      version = "0-unstable-2024-09-05";
       src = fetchFromGitHub {
         pname = "pcsx2_patches-source";
         inherit (self) version;
         owner = "PCSX2";
         repo = "pcsx2_patches";
-        rev = "9ea7fca481e1e4c2263ca69f9a5c9a70c92626dc";
-        hash = "sha256-T0yTTW6P/NrZsANoduj+gCXyd5qqDRETxLblmnVnP/o=";
+        rev = "377f30ae19acde655cc412086fa1840d16d54a93";
+        hash = "sha256-g2SMMC/oHSF0G3+zwvk1vOoQgYFrPd3eaZ0jgGJIr5g=";
       };
     };
   in
