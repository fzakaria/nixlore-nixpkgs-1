From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] opentabletdriver: format with nixfmt-rfc-style
Date: Thu, 12 Dec 2024 14:47:48 +0000
Message-ID: <364616.patch.cc872dc83d26@nixpkgs.nixlore.dev>
In-Reply-To: <364616@nixpkgs.nixlore.dev>
References: <364616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364616/commits/cc872dc83d2657f9d5c89a50ee97113d66b3f53b
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentabletdriver/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/op/opentabletdriver/package.nix b/pkgs/by-name/op/opentabletdriver/package.nix
index c406638bb87a..3843144e4604 100644
--- a/pkgs/by-name/op/opentabletdriver/package.nix
+++ b/pkgs/by-name/op/opentabletdriver/package.nix
@@ -1,21 +1,21 @@
 {
   lib,
   buildDotnetModule,
+  copyDesktopItems,
+  coreutils,
+  dotnetCorePackages,
   fetchFromGitHub,
   gtk3,
-  libX11,
-  libXrandr,
+  jq,
   libappindicator,
   libevdev,
   libnotify,
-  udev,
-  copyDesktopItems,
+  libX11,
+  libXrandr,
   makeDesktopItem,
   nixosTests,
+  udev,
   wrapGAppsHook3,
-  jq,
-  coreutils,
-  dotnetCorePackages,
 }:
 
 buildDotnetModule rec {
@@ -58,11 +58,11 @@ buildDotnetModule rec {
 
   runtimeDeps = [
     gtk3
-    libX11
-    libXrandr
     libappindicator
     libevdev
     libnotify
+    libX11
+    libXrandr
     udev
   ];
 
