From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/44] rPackages.fangs: fixed build
Date: Wed, 05 Mar 2025 21:37:37 +0000
Message-ID: <387412.patch.30ce03f656d3@nixpkgs.nixlore.dev>
In-Reply-To: <387412@nixpkgs.nixlore.dev>
References: <387412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387412/commits/30ce03f656d312f0efee38d546ea22b439f47e5b
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 615ddf5e866c..1b2ddd0fffb7 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -370,7 +370,7 @@ let
     diversitree = with pkgs; [ gsl fftw ];
     exactextractr = [ pkgs.geos ];
     EMCluster = [ pkgs.lapack ];
-    fangs = [ pkgs.cargo ];
+    fangs = with pkgs; [ cargo rustc ];
     fastpng = [ pkgs.zlib.dev ];
     fcl = with pkgs; [ cargo rustc ];
     fftw = [ pkgs.fftw.dev ];
