From: "arminius-smh" <armin@sprejz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprlauncher: 0.1.2 -> 0.2.2
Date: Wed, 13 Nov 2024 21:41:13 +0000
Message-ID: <355756.patch.6b8507d724ad@nixpkgs.nixlore.dev>
In-Reply-To: <355756@nixpkgs.nixlore.dev>
References: <355756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355756/commits/6b8507d724ad51e0e80b85b2e454f682464869cb
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprlauncher/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyprlauncher/package.nix b/pkgs/by-name/hy/hyprlauncher/package.nix
index 6f81ac39dd0c..74db3f447e0a 100644
--- a/pkgs/by-name/hy/hyprlauncher/package.nix
+++ b/pkgs/by-name/hy/hyprlauncher/package.nix
@@ -6,21 +6,22 @@
   glib,
   pango,
   gtk4,
+  gtk4-layer-shell,
   wrapGAppsHook4,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "hyprlauncher";
-  version = "0.1.2";
+  version = "0.2.2";
 
   src = fetchFromGitHub {
     owner = "hyprutils";
     repo = "hyprlauncher";
     rev = "refs/tags/v${version}";
-    hash = "sha256-SxsCfEHrJpFSi2BEFFqmJLGJIVzkluDU6ogKkTRT9e8=";
+    hash = "sha256-E6/V9p5YIjg3/Svw70GwY1jibkg2xnzdAvmphc0xbQQ=";
   };
 
-  cargoHash = "sha256-MENreS+DXdJIurWUqHbeb0cCJlRnjjW1bmGdg0QoxlQ=";
+  cargoHash = "sha256-gkBpBlBR9Y2dkuqK7X/sxKdS9staFsbHv3Slg9UvP3A=";
 
   strictDeps = true;
 
@@ -32,6 +33,7 @@ rustPlatform.buildRustPackage rec {
     glib
     pango
     gtk4
+    gtk4-layer-shell
   ];
 
   meta = {
