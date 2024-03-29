From: "Daniel Underwood" <git@danielunderwood.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prusa-slicer: 2.7.2 -> 2.7.3
Date: Fri, 29 Mar 2024 13:57:16 +0000
Message-ID: <299998.patch.37f61fa6238a@nixpkgs.nixlore.dev>
In-Reply-To: <299998@nixpkgs.nixlore.dev>
References: <299998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299998/commits/37f61fa6238aabf4f5e094ae0085e240ba81e6a9
X-GitHub-Login: danielunderwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/prusa-slicer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index 0a9e0c23fae9..959b13eea912 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -66,12 +66,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "prusa-slicer";
-  version = "2.7.2";
+  version = "2.7.3";
 
   src = fetchFromGitHub {
     owner = "prusa3d";
     repo = "PrusaSlicer";
-    hash = "sha256-IZRw6qEe4hM/Sfhx0je11vaMHeuW/e4ZP5zMTuptb2k=";
+    hash = "sha256-pV9KQlZoCQZWi12VUKntKzFUuZgGpDoh1aNMoAHTbZI=";
     rev = "version_${finalAttrs.version}";
   };
 
