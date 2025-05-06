From: =?utf-8?q?Mustafa_=C3=87al=C4=B1=C5=9Fkan?= <muscaln@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fritzing: 1.0.4 -> 1.0.5
Date: Tue, 06 May 2025 19:21:22 +0000
Message-ID: <404723.patch.30bd4e46cc8a@nixpkgs.nixlore.dev>
In-Reply-To: <404723@nixpkgs.nixlore.dev>
References: <404723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404723/commits/30bd4e46cc8af5cafa41d9d1274ee0fcf16e1e71
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/fritzing/default.nix           | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/electronics/fritzing/default.nix b/pkgs/applications/science/electronics/fritzing/default.nix
index 8b0fd62a5564..e467656e5290 100644
--- a/pkgs/applications/science/electronics/fritzing/default.nix
+++ b/pkgs/applications/science/electronics/fritzing/default.nix
@@ -21,13 +21,13 @@
 let
   # SHA256 of the fritzing-parts HEAD on the master branch,
   # which contains the latest stable parts definitions
-  partsSha = "76235099ed556e52003de63522fdd74e61d53a36";
+  partsSha = "4f7d39b22a6c307e6cca62c7f78eae96696e8b2c";
 
   parts = fetchFromGitHub {
     owner = "fritzing";
     repo = "fritzing-parts";
     rev = partsSha;
-    hash = "sha256-1QVcPbRBOSYnNFsp7B2OyPXYuPaINRv9yEqGZFd662Y=";
+    hash = "sha256-mAzY5CVZJF5hAvWVlDiYRxoB+9mGDG9OI/8n9aY5aFE=";
   };
 
   # Header-only library
@@ -41,13 +41,13 @@ in
 
 stdenv.mkDerivation {
   pname = "fritzing";
-  version = "1.0.4";
+  version = "1.0.5";
 
   src = fetchFromGitHub {
     owner = "fritzing";
     repo = "fritzing-app";
-    rev = "a8c6ef7cf66f7a42b9b233d6137f1b70a9573a25";
-    hash = "sha256-a/bWAUeDPj3g8BECOlXuqyCi4JgGLLs1605m380Drt0=";
+    rev = "b9add9eaa7c426963de20c8514a69d3f15e83bdf";
+    hash = "sha256-OnIX+2eXT0JAs6VgSAIr1t+2DhpoUDgKVGPFjjZrKas=";
   };
 
   patches = [
