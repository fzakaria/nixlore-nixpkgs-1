From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dlib: 19.24.5 -> 19.24.6
Date: Sat, 10 Aug 2024 14:27:47 +0000
Message-ID: <333695.patch.c7f6e89aabed@nixpkgs.nixlore.dev>
In-Reply-To: <333695@nixpkgs.nixlore.dev>
References: <333695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333695/commits/c7f6e89aabedc9dd1c38cd8cb9c132534bfe40fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/dlib/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/dlib/default.nix b/pkgs/development/libraries/dlib/default.nix
index 7aba10fcc018..8d85fc3325e2 100644
--- a/pkgs/development/libraries/dlib/default.nix
+++ b/pkgs/development/libraries/dlib/default.nix
@@ -19,13 +19,13 @@
 }@inputs:
 (if cudaSupport then cudaPackages.backendStdenv else inputs.stdenv).mkDerivation rec {
   pname = "dlib";
-  version = "19.24.5";
+  version = "19.24.6";
 
   src = fetchFromGitHub {
     owner = "davisking";
     repo = "dlib";
-    rev = "v${version}";
-    sha256 = "sha256-ge35ZytgEbUVG2IWEPp6o9qhQ6z8UnuBR1k7sMRr4j0=";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-BpE7ZrtiiaDqwy1G4IHOQBJMr6sAadFbRxsdObs1SIY=";
   };
 
   postPatch = ''
