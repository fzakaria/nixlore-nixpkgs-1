From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.DEploid_utils: fixed build
Date: Fri, 18 Apr 2025 18:23:37 +0000
Message-ID: <399814.patch.764992ac5707@nixpkgs.nixlore.dev>
In-Reply-To: <399814@nixpkgs.nixlore.dev>
References: <399814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399814/commits/764992ac570709419a89e55b8da5b48b5ec66987
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index c8433e45bb9b..47bedf01e97a 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -472,6 +472,7 @@ let
       ]
       ++ lib.optional stdenv.hostPlatform.isDarwin pkgs.llvmPackages.openmp;
     devEMF = with pkgs; [ xorg.libXft.dev ];
+    DEploid_utils = [ pkgs.zlib.dev ];
     diversitree = with pkgs; [
       gsl
       fftw
