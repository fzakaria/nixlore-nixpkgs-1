From: "unlsycn" <unlsycn@unlsycn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circt: 1.113.0 -> 1.114.0
Date: Sun, 20 Apr 2025 06:38:14 +0000
Message-ID: <400272.patch.34e6773ed9cc@nixpkgs.nixlore.dev>
In-Reply-To: <400272@nixpkgs.nixlore.dev>
References: <400272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400272/commits/34e6773ed9cca1024c1b502e0c763f69332f79d0
X-GitHub-Login: unlsycn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: unlsycn <unlsycn@unlsycn.com>
---
 pkgs/by-name/ci/circt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/circt/package.nix b/pkgs/by-name/ci/circt/package.nix
index 3ab99086930d..304fb61ac210 100644
--- a/pkgs/by-name/ci/circt/package.nix
+++ b/pkgs/by-name/ci/circt/package.nix
@@ -19,12 +19,12 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "circt";
-  version = "1.113.0";
+  version = "1.114.0";
   src = fetchFromGitHub {
     owner = "llvm";
     repo = "circt";
     rev = "firtool-${version}";
-    hash = "sha256-hzS9ztX2/n4PJIerwQ5DNIuV6975KgyitOvG2jHNM/w=";
+    hash = "sha256-wNgaOQaL5Vl9bvFMpYNijvyYxlSccGiSsxfk0QRpMCo=";
     fetchSubmodules = true;
   };
 
