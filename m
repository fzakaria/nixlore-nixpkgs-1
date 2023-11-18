From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/95] perlPackages.Imager: 1.020 -> 1.022
Date: Sat, 18 Nov 2023 21:37:55 +0000
Message-ID: <268374.patch.19ff56a4e64a@nixpkgs.nixlore.dev>
In-Reply-To: <268374@nixpkgs.nixlore.dev>
References: <268374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268374/commits/19ff56a4e64a9a3caf498e963146fec4b77604ca
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 96659bd87743..d4dc7cf60bf4 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -12478,10 +12478,10 @@ with self; {
 
   Imager = buildPerlPackage {
     pname = "Imager";
-    version = "1.020";
+    version = "1.022";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TO/TONYC/Imager-1.020.tar.gz";
-      hash = "sha256-1vEMzP3kCd5l7DE3Pyy38kuW0d1Pc+45tsZnuODUhCk=";
+      url = "mirror://cpan/authors/id/T/TO/TONYC/Imager-1.022.tar.gz";
+      hash = "sha256-3nYdmIDy4fd894yx92xNhbk093nvjVWUft0POrDlkEY=";
     };
     buildInputs = [ pkgs.freetype pkgs.fontconfig pkgs.libjpeg pkgs.libpng ];
     makeMakerFlags = [ "--incpath ${pkgs.libjpeg.dev}/include" "--libpath ${pkgs.libjpeg.out}/lib" "--incpath" "${pkgs.libpng.dev}/include" "--libpath" "${pkgs.libpng.out}/lib" ];
