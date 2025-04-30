From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sladeUnstable: 3.2.6-unstable-2024-11-26 -> 3.2.7-unstable-2025-04-22
Date: Wed, 30 Apr 2025 23:39:58 +0000
Message-ID: <403176.patch.16c8180b7597@nixpkgs.nixlore.dev>
In-Reply-To: <403176@nixpkgs.nixlore.dev>
References: <403176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403176/commits/16c8180b75973f64feb8f3ddb51176b632d0ea6e
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/doom-ports/slade/git.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/games/doom-ports/slade/git.nix b/pkgs/games/doom-ports/slade/git.nix
index ab13b9fa3195..b64811ad5eeb 100644
--- a/pkgs/games/doom-ports/slade/git.nix
+++ b/pkgs/games/doom-ports/slade/git.nix
@@ -8,27 +8,27 @@
   zip,
   wxGTK,
   gtk3,
-  sfml,
+  sfml_2,
   fluidsynth,
   curl,
-  freeimage,
   ftgl,
   glew,
   lua,
   mpg123,
   wrapGAppsHook3,
   unstableGitUpdater,
+  libwebp,
 }:
 
 stdenv.mkDerivation {
   pname = "slade";
-  version = "3.2.6-unstable-2024-11-26";
+  version = "3.2.7-unstable-2025-04-22";
 
   src = fetchFromGitHub {
     owner = "sirjuddington";
     repo = "SLADE";
-    rev = "f8ca52edf98e649c6455f6cc32f7aa361e41babe";
-    hash = "sha256-h43kYVLDxr1Z3vKJ+IZaDmvkerUdGJFLzJrPj0b2VUI=";
+    rev = "f8584231353845148c7623990dd90291fcb70f33";
+    hash = "sha256-tP84FfSjfOxFh8S7GuyHB0M13Svx6SLbloo8xt9oORU=";
   };
 
   nativeBuildInputs = [
@@ -42,14 +42,14 @@ stdenv.mkDerivation {
   buildInputs = [
     wxGTK
     gtk3
-    sfml
+    sfml_2
     fluidsynth
     curl
-    freeimage
     ftgl
     glew
     lua
     mpg123
+    libwebp
   ];
 
   cmakeFlags = [
