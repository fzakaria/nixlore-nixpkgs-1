From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-compute-runtime: 24.52.32224.5 -> 24.52.32224.13
Date: Tue, 11 Feb 2025 11:18:28 +0000
Message-ID: <381134.patch.c880c2cf2cf2@nixpkgs.nixlore.dev>
In-Reply-To: <381134@nixpkgs.nixlore.dev>
References: <381134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381134/commits/c880c2cf2cf2d648ca7be8716b0e320a3449c054
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-compute-runtime/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intel-compute-runtime/package.nix b/pkgs/by-name/in/intel-compute-runtime/package.nix
index e23cab5ffb20..ef12a10e3649 100644
--- a/pkgs/by-name/in/intel-compute-runtime/package.nix
+++ b/pkgs/by-name/in/intel-compute-runtime/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "intel-compute-runtime";
-  version = "24.52.32224.5";
+  version = "24.52.32224.13";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "compute-runtime";
     rev = version;
-    hash = "sha256-Unoh33bZFsMCqJ2hWEYVEdMF2V/aSIDynThz1pUyM7Q=";
+    hash = "sha256-lqqK3oAdKiNpHfmvLIsA1h1pyCh1RTvTu3EcXeI7JzA=";
   };
 
   nativeBuildInputs = [
