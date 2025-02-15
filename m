From: "Fournux" <fournux@outlook.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_gnome-extension-manager:_0.6.0_=E2=86=92_0.6.1?=
Date: Sat, 15 Feb 2025 09:24:00 +0000
Message-ID: <382270.patch.646f2d7e65f0@nixpkgs.nixlore.dev>
In-Reply-To: <382270@nixpkgs.nixlore.dev>
References: <382270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382270/commits/646f2d7e65f05a2724bf78b07d52a974aa8a3b42
X-GitHub-Login: Fournux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mjakeman/extension-manager/releases/tag/v0.6.1
---
 pkgs/by-name/gn/gnome-extension-manager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-extension-manager/package.nix b/pkgs/by-name/gn/gnome-extension-manager/package.nix
index c9b30dc62050..bdc7a3f91992 100644
--- a/pkgs/by-name/gn/gnome-extension-manager/package.nix
+++ b/pkgs/by-name/gn/gnome-extension-manager/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gnome-extension-manager";
-  version = "0.6.0";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "mjakeman";
     repo = "extension-manager";
     rev = "v${version}";
-    hash = "sha256-AotIzFCx4k7XLdk+2eFyJgrG97KC1wChnSlpLdk90gE=";
+    hash = "sha256-0AK7wU04gQCS/3FvoAwAEmaP/jC23EduOSRncLjt4l8=";
   };
 
   nativeBuildInputs = [
