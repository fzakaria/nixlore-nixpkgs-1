From: "TheDuckWithAMonocle" <87075822+TheDuckWithAMonocle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] updated hash
Date: Fri, 05 Jan 2024 09:09:31 +0000
Message-ID: <278894.patch.753aae084fc6@nixpkgs.nixlore.dev>
In-Reply-To: <278894@nixpkgs.nixlore.dev>
References: <278894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278894/commits/753aae084fc6f380624c641825280a3d27383e58
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/lbry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/lbry/default.nix b/pkgs/applications/video/lbry/default.nix
index cadd38523ca1..91010179c6bb 100644
--- a/pkgs/applications/video/lbry/default.nix
+++ b/pkgs/applications/video/lbry/default.nix
@@ -2,7 +2,7 @@
 
 let
   pname = "lbry-desktop";
-  version = "0.53.8";
+  version = "0.53.9";
 in appimageTools.wrapAppImage rec {
   name = "${pname}-${version}";
 
@@ -12,7 +12,7 @@ in appimageTools.wrapAppImage rec {
     src = fetchurl {
       url = "https://github.com/lbryio/lbry-desktop/releases/download/v${version}/LBRY_${version}.AppImage";
       # Gotten from latest-linux.yml
-      hash = "sha512-WZB2pMzSuWGPj6uad+rIECOhuWEOxi0hVUQifOrhUrKj4SnBDws+oy7V2+NpDGkzbG+Kf3IO8rcWBD4wfFoo2Q==";
+      hash = "6AhlSq0NiOxPx25uMYrQypPiiFtJzI/vZMns/l5ALFZ4BKlLtUVqLv1DvVcnuYxmuTMvw6Ylf4Whr/Knp8lRbA==";
     };
   };
 
