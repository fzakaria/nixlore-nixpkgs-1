From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] openscad-unstable: dependency tbb_2021_11 -> tbb_2022_0
Date: Thu, 05 Jun 2025 07:14:27 +0000
Message-ID: <414157.patch.5cf804d8a37e@nixpkgs.nixlore.dev>
In-Reply-To: <414157@nixpkgs.nixlore.dev>
References: <414157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414157/commits/5cf804d8a37ecd13f0dbb5f056a9d11f00aa694a
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2f9dc9ff3c8f4abff18ecebb51d3ee6ffaa2dc5e)
---
 pkgs/by-name/op/openscad-unstable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
index 973770cab6ef..9a34bf9414e1 100644
--- a/pkgs/by-name/op/openscad-unstable/package.nix
+++ b/pkgs/by-name/op/openscad-unstable/package.nix
@@ -34,7 +34,7 @@
   mesa,
   mpfr,
   python3,
-  tbb_2021_11,
+  tbb_2022_0,
   wayland,
   wayland-protocols,
   wrapGAppsHook3,
@@ -81,7 +81,7 @@ clangStdenv.mkDerivation rec {
     [
       clipper2
       glm
-      tbb_2021_11
+      tbb_2022_0
       mimalloc
       boost
       cairo
