From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] inochi-*: add missing libGL and libX11
Date: Sun, 06 Apr 2025 18:02:51 +0000
Message-ID: <396612.patch.079175aa9534@nixpkgs.nixlore.dev>
In-Reply-To: <396612@nixpkgs.nixlore.dev>
References: <396612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396612/commits/079175aa953497be2300407b7557da74cc4e20f8
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/inochi2d/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/misc/inochi2d/generic.nix b/pkgs/applications/misc/inochi2d/generic.nix
index 0a08ebbaae73..b143fa271636 100644
--- a/pkgs/applications/misc/inochi2d/generic.nix
+++ b/pkgs/applications/misc/inochi2d/generic.nix
@@ -16,6 +16,7 @@
   zenity,
   luajit_2_1,
   libGL,
+  libX11,
 
   builderArgs,
 }:
@@ -56,6 +57,8 @@ buildDubPackage (
       dbus
       freetype
       SDL2
+      libGL
+      libX11
     ];
 
     dontUseCmakeConfigure = true;
