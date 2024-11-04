From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gossip: pin to ffmpeg 6
Date: Mon, 04 Nov 2024 14:38:13 +0000
Message-ID: <353652.patch.3cc9bcbf33d3@nixpkgs.nixlore.dev>
In-Reply-To: <353652@nixpkgs.nixlore.dev>
References: <353652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353652/commits/3cc9bcbf33d3d3af63f874d5f90afa1bdf5a1708
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gossip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gossip/package.nix b/pkgs/by-name/go/gossip/package.nix
index 01716c60642b..5540497e35c8 100644
--- a/pkgs/by-name/go/gossip/package.nix
+++ b/pkgs/by-name/go/gossip/package.nix
@@ -2,7 +2,7 @@
   cmake,
   darwin,
   fetchFromGitHub,
-  ffmpeg,
+  ffmpeg_6,
   fontconfig,
   git,
   lib,
@@ -65,7 +65,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs =
     [
-      ffmpeg
+      ffmpeg_6
       fontconfig
       libGL
       libxkbcommon
