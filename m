From: "stalkerhumanoid" <yamamoto.artie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update beets-unstable to 2024-01-17
Date: Wed, 21 Feb 2024 01:59:45 +0000
Message-ID: <290335.patch.73e91f1cf1af@nixpkgs.nixlore.dev>
In-Reply-To: <290335@nixpkgs.nixlore.dev>
References: <290335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290335/commits/73e91f1cf1af0aeb2d9d77ab62893e0c952c6619
X-GitHub-Login: stalkerhumanoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
index 391974c4a4fd..0f705342338f 100644
--- a/pkgs/tools/audio/beets/default.nix
+++ b/pkgs/tools/audio/beets/default.nix
@@ -70,12 +70,12 @@ lib.makeExtensible (self: {
 
   beets-unstable = callPackage ./common.nix {
     inherit python3Packages;
-    version = "unstable-2023-10-26";
+    version = "unstable-2024-01-17";
     src = fetchFromGitHub {
       owner = "beetbox";
       repo = "beets";
-      rev = "6655760732100f5387fad2d2890c015ee5039981";
-      hash = "sha256-Nz9BHtacYpJMLmB3f9WFg6GvMa+BuUhiNbJ9cyannek=";
+      rev = "7f1250dd0a286b099d032fe65d1c287b0ed37d46";
+      hash = "sha256-XZEJeG0s6xEjhzxYvroGhFJ9hrIRZfVyccA1RkL1Vxc=";
     };
     extraPatches = [
       # Bash completion fix for Nix
