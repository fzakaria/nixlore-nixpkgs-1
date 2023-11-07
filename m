From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] cudaPackages.cuda-samples: alphabetize arguments
Date: Tue, 07 Nov 2023 18:25:56 +0000
Message-ID: <266115.patch.83d5298d37fd@nixpkgs.nixlore.dev>
In-Reply-To: <266115@nixpkgs.nixlore.dev>
References: <266115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266115/commits/83d5298d37fd77d812787950f0e16a16b5ecf1bb
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/cuda/cuda-samples/generic.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/test/cuda/cuda-samples/generic.nix b/pkgs/test/cuda/cuda-samples/generic.nix
index e88d7b0c3159..e690f32959f2 100644
--- a/pkgs/test/cuda/cuda-samples/generic.nix
+++ b/pkgs/test/cuda/cuda-samples/generic.nix
@@ -1,15 +1,15 @@
-{ lib
+{ autoAddOpenGLRunpathHook
 , backendStdenv
 , cmake
-, fetchFromGitHub
-, fetchpatch
-, autoAddOpenGLRunpathHook
 , cudatoolkit
 , cudaVersion
+, fetchFromGitHub
+, fetchpatch
+, freeimage
+, glfw3
+, lib
 , pkg-config
 , sha256
-, glfw3
-, freeimage
 }:
 backendStdenv.mkDerivation (finalAttrs: {
   pname = "cuda-samples";
