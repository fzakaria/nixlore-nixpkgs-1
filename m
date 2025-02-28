From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/59] rPackages.flint: fixed build
Date: Fri, 28 Feb 2025 22:52:38 +0000
Message-ID: <385925.patch.ba049fb49338@nixpkgs.nixlore.dev>
In-Reply-To: <385925@nixpkgs.nixlore.dev>
References: <385925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385925/commits/ba049fb49338b4b1702bc61f514fd1d409ac5c41
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 615ddf5e866c..c784697e4804 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -375,6 +375,7 @@ let
     fcl = with pkgs; [ cargo rustc ];
     fftw = [ pkgs.fftw.dev ];
     fftwtools = with pkgs; [ fftw.dev pkg-config ];
+    flint = with pkgs; [ pkg-config gmp.dev mpfr.dev flint3 ];
     fingerPro = [ pkgs.gsl ];
     Formula = [ pkgs.gmp ];
     frailtyMMpen = [ pkgs.gsl ];
