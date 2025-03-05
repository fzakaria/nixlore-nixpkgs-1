From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/44] rPackages.cpp11bigwig: fixed build
Date: Wed, 05 Mar 2025 21:37:36 +0000
Message-ID: <387412.patch.a481134519be@nixpkgs.nixlore.dev>
In-Reply-To: <387412@nixpkgs.nixlore.dev>
References: <387412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387412/commits/a481134519beea64d025051aeccca8598f040a18
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 615ddf5e866c..90d7879b1bdf 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -401,6 +401,7 @@ let
     RNiftyReg = with pkgs; [ zlib.dev ];
     highs = [ pkgs.which pkgs.cmake ];
     crc32c = [ pkgs.which pkgs.cmake ];
+    cpp11bigwig = with pkgs; [ zlib.dev curl.dev ];
     rbedrock = [ pkgs.zlib.dev pkgs.which pkgs.cmake ];
     HiCseg = [ pkgs.gsl ];
     imager = [ pkgs.xorg.libX11.dev ];
