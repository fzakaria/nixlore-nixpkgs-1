From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinelerra: 2.3-unstable-2024-03-20 -> 2.3-unstable-2025-01-25
Date: Sat, 08 Feb 2025 21:17:37 +0000
Message-ID: <380460.patch.59f85325e59e@nixpkgs.nixlore.dev>
In-Reply-To: <380460@nixpkgs.nixlore.dev>
References: <380460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380460/commits/59f85325e59e868bc260d05fbcfca3177bd198b4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b891fd2983a798c3fec6895c913ce7f5e4a0ede4)
---
 pkgs/by-name/ci/cinelerra/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ci/cinelerra/package.nix b/pkgs/by-name/ci/cinelerra/package.nix
index adbaf1de6f80..0ac6c361003a 100644
--- a/pkgs/by-name/ci/cinelerra/package.nix
+++ b/pkgs/by-name/ci/cinelerra/package.nix
@@ -45,13 +45,13 @@
 
 stdenv.mkDerivation {
   pname = "cinelerra-cv";
-  version = "2.3-unstable-2024-03-20";
+  version = "2.3-unstable-2025-01-25";
 
   src = fetchFromGitHub {
     owner = "cinelerra-cv-team";
     repo = "cinelerra-cv";
-    rev = "18a693425f78f7c4c68b5a342efce3e8db2a30dc";
-    hash = "sha256-+47Xa63GoKiQzEXbxmKUwJLDIFUnzc/FfxRPXCCxzpE=";
+    rev = "fb6eb391fe907d0f3b48b90f87e7a416408054f3";
+    hash = "sha256-mu6yY44IlbmoBn1DUARQm5p16y6WShPc3gVML8+59xc=";
   };
 
   preConfigure = ''
