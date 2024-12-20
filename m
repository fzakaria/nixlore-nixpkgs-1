From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jjui: 0-unstable-2024-12-10 -> 0.1
Date: Fri, 20 Dec 2024 09:59:52 +0000
Message-ID: <366761.patch.c951613d3cb3@nixpkgs.nixlore.dev>
In-Reply-To: <366761@nixpkgs.nixlore.dev>
References: <366761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366761/commits/c951613d3cb3d61b14c890238017d0685ff359f9
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jj/jjui/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/jj/jjui/package.nix b/pkgs/by-name/jj/jjui/package.nix
index 31930afb6f63..625fad1d092c 100644
--- a/pkgs/by-name/jj/jjui/package.nix
+++ b/pkgs/by-name/jj/jjui/package.nix
@@ -4,18 +4,18 @@
   fetchFromGitHub,
   nix-update-script,
 }:
-buildGoModule {
+buildGoModule rec {
   pname = "jjui";
-  version = "0-unstable-2024-12-10";
+  version = "0.1";
 
   src = fetchFromGitHub {
     owner = "idursun";
     repo = "jjui";
-    rev = "525c8042a51710cdaefa91176af68a22ad0045bd";
-    hash = "sha256-WSlcJFLOe5UVvWubSPP391+AxepEa5M6GpmZnjYMjww=";
+    rev = "v${version}";
+    hash = "sha256-MdSzY2JWL34qB13mX4FWG/4wzl30FmATYQ09N1v5Isc=";
   };
 
-  vendorHash = "sha256-kg5b3tzwyAhn00GwdUDf4OdYZvCJZHgkgpzHFWy5SxI=";
+  vendorHash = "sha256-pzbOFXSlEebc4fCyNyQSdeVqar+HfEjsSyJo+mHkQeg=";
 
   postFixup = ''
     mv $out/bin/cmd $out/bin/jjui
