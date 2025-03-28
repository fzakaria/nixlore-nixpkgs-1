From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nordic: 2.2.0-unstable-2024-06-25 -> 2.2.0-unstable-2025-03-21
Date: Fri, 28 Mar 2025 19:50:03 +0000
Message-ID: <394091.patch.6c743afe8a8e@nixpkgs.nixlore.dev>
In-Reply-To: <394091@nixpkgs.nixlore.dev>
References: <394091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394091/commits/6c743afe8a8e1bd37d8dc79c1bf096607dccf468
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/nordic/default.nix | 38 +++++++++++++++--------------
 1 file changed, 20 insertions(+), 18 deletions(-)

diff --git a/pkgs/data/themes/nordic/default.nix b/pkgs/data/themes/nordic/default.nix
index 39579b3a150f..58fe0779f17a 100644
--- a/pkgs/data/themes/nordic/default.nix
+++ b/pkgs/data/themes/nordic/default.nix
@@ -8,72 +8,73 @@
   plasma-framework,
   plasma-workspace,
 }:
+
 stdenvNoCC.mkDerivation rec {
   pname = "nordic";
-  version = "2.2.0-unstable-2024-06-25";
+  version = "2.2.0-unstable-2025-03-21";
 
   srcs = [
     (fetchFromGitHub {
       owner = "EliverLara";
       repo = pname;
-      rev = "8f7bcdb597778b7233c97423f19c936e6c5d4abf";
-      hash = "sha256-fNPrBpdJS164DezKEnLixGUQxCW5RQ97Oj6BNI3Dr34=";
+      rev = "0b5c46f3454ec8b8f3a8acd41993b92ee44e4a62";
+      hash = "sha256-8BN1d/hsfkNWvdqsVyorRRZlj81/iAqJbONWIzy4iKw=";
       name = "Nordic";
     })
 
     (fetchFromGitHub {
       owner = "EliverLara";
       repo = pname;
-      rev = "ae071e635055e8401e120d652602a183110bb91d";
-      hash = "sha256-YOfy2TNxq5FKB311C9t26WtrWefSdVdMNAq458BO5bQ=";
+      rev = "8713c00c38a9b5fe82199892edff7623033910a0";
+      hash = "sha256-v3jQF2wN55/7CtQu2jYQU11RdPKzdEzoXjDebyLg518=";
       name = "Nordic-standard-buttons";
     })
 
     (fetchFromGitHub {
       owner = "EliverLara";
       repo = pname;
-      rev = "07e62d14347ae233a857ed77b72d8c8e7a108a6e";
-      hash = "sha256-7S+d9oQjewtVgIlr8OxCNU0OdZyoPNELtV6LtMhkoQ8=";
+      rev = "55f21590db56e9d68d95831cc1e98d9f08dcbf6b";
+      hash = "sha256-tnXeS8VffzUgPTtGbTVEX7IGSoihqeCHtKO5+EuYxaE=";
       name = "Nordic-darker";
     })
 
     (fetchFromGitHub {
       owner = "EliverLara";
       repo = pname;
-      rev = "3a7a56656a50d65e85bea58c649088a5aaa30690";
-      hash = "sha256-WYaFsGqBNf5K5uAqnC8I5o7NC7MRNqGFJ0hLkB24RxU=";
+      rev = "8976bf0bd88b6604c6d88a504ef66537997e1167";
+      hash = "sha256-uz/gPELRABT6PoHSihN3lC25KswaQt7xyVfm3Ux7F5U=";
       name = "Nordic-darker-standard-buttons";
     })
 
     (fetchFromGitHub {
       owner = "EliverLara";
       repo = pname;
-      rev = "db4fd3af7e2af0ff962296b2881a94b14fa73e66";
-      hash = "sha256-U6o99D62H2BIvUV/xHc+wtbIFDdxxPxQWu5/f8NWhQ0=";
+      rev = "d02b961b754c2b5144dbb5a4ac52fca149b44d5f";
+      hash = "sha256-xncXYKfocuv6AOmG8XX1/ahcERYGRRU8d0b7zJmhz5Q=";
       name = "Nordic-bluish-accent";
     })
 
     (fetchFromGitHub {
       owner = "EliverLara";
       repo = pname;
-      rev = "f75e18799b804d17b97eead583548b9415faddb6";
-      hash = "sha256-O0vad/gWUQ2B/2hz2uoSyRa1gM6N3ZbtOLyDJTNhIQo=";
+      rev = "40c954e0134ad77113cec4d83e8381a55b735e34";
+      hash = "sha256-qRL/o11bQ2RQgJq9nmrr+HFZKoEhASvxr1R4tra2BwA=";
       name = "Nordic-bluish-accent-standard-buttons";
     })
 
     (fetchFromGitHub {
       owner = "EliverLara";
       repo = "${pname}-polar";
-      rev = "9f109cad906cb47c188557b8f3d324dad394a008";
-      hash = "sha256-+buFwFhk10qwsfS6DwUQzE0/F67BcoS+zXGk8wKn1Bc=";
+      rev = "6f32e3708355fbf9ac04342361134a2d45b4ce5d";
+      hash = "sha256-j70j0WqGzzkvNTVrkg0Zz+wVrs3/JdPVO8gliUSXRnc=";
       name = "Nordic-Polar";
     })
 
     (fetchFromGitHub {
       owner = "EliverLara";
       repo = "${pname}-polar";
-      rev = "60f63d9d54d93bda0529b8a6fae32427d00ae73c";
-      hash = "sha256-565iCxMX5Jms+nN0nRFp25YJ/sfKt13sAoIrEgoXGtg=";
+      rev = "ca23b9460713e72defae777162175921beae6e27";
+      hash = "sha256-wkmmpviQBGoE/+/tPTIIgkWFUYtYney5Yz12m8Zlak8=";
       name = "Nordic-Polar-standard-buttons";
     })
   ];
@@ -133,7 +134,8 @@ stdenvNoCC.mkDerivation rec {
     mv -v $out/share/themes/Nordic/kde/cursors/*-cursors $out/share/icons/
 
     rm -rf $out/share/plasma/look-and-feel/*/contents/{logout,osd,components}
-    rm -rf $out/share/plasma/desktoptheme/*/contents/{{defaults,splash,previews}
+    rm -rf $out/share/plasma/desktoptheme/*/contents/{defaults,splash,previews}
+    rm -rf $out/share/Kvantum/*.tar.xz
 
     mkdir -p $sddm/share/sddm/themes
     mv -v $out/share/themes/Nordic/kde/sddm/* $sddm/share/sddm/themes/
