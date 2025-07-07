From: "Minionflo" <git@minionflo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdl: 0-unstable-2025-03-19 -> 0-unstable-2025-07-07
Date: Mon, 07 Jul 2025 11:43:38 +0000
Message-ID: <423182.patch.5b1e9a3f5a9f@nixpkgs.nixlore.dev>
In-Reply-To: <423182@nixpkgs.nixlore.dev>
References: <423182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423182/commits/5b1e9a3f5a9fb689ba6383ecbdf4d7c9513cdf9d
X-GitHub-Login: minionflo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qd/qdl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qd/qdl/package.nix b/pkgs/by-name/qd/qdl/package.nix
index 068fee74de2d..0297ef7dbf3b 100644
--- a/pkgs/by-name/qd/qdl/package.nix
+++ b/pkgs/by-name/qd/qdl/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qdl";
-  version = "0-unstable-2025-03-19";
+  version = "0-unstable-2025-07-07";
 
   src = fetchFromGitHub {
     owner = "linux-msm";
     repo = "qdl";
-    rev = "30ac3a8abcfb0825157185f11e595d0c7562c0df";
-    hash = "sha256-5ZV39whIm8qJIBLNdAsR2e8+f0jYjwE9dGNgh6ARPUY=";
+    rev = "cd3272350328185b1d4f7de08fdecf38f8fd31be";
+    hash = "sha256-Q4XcnBfr4wk2Kt0iLwF8niYoofg1YuXUehkg3G/gNOo=";
   };
 
   postPatch = ''
