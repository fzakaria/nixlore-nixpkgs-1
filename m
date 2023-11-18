From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/95] perlPackages.MathBigIntGMP: 1.6013 -> 1.6014
Date: Sat, 18 Nov 2023 21:38:00 +0000
Message-ID: <268374.patch.52cc821b82d9@nixpkgs.nixlore.dev>
In-Reply-To: <268374@nixpkgs.nixlore.dev>
References: <268374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268374/commits/52cc821b82d91ff3684c4279bd0987ffa2493c27
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 51436580a023..e18845bdbd22 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -15226,10 +15226,10 @@ with self; {
 
   MathBigIntGMP = buildPerlPackage {
     pname = "Math-BigInt-GMP";
-    version = "1.6013";
+    version = "1.6014";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PJ/PJACKLAM/Math-BigInt-GMP-1.6013.tar.gz";
-      hash = "sha256-yxqS4CJn1AUV+OA6TiEvZv0wfJdMu9MT4j3jL98Q9rU=";
+      url = "mirror://cpan/authors/id/P/PJ/PJACKLAM/Math-BigInt-GMP-1.6014.tar.gz";
+      hash = "sha256-ML6ZtIFsgvhsD51fzGViIzRt9soSjmmoWtzym+pQbJw=";
     };
     buildInputs = [ pkgs.gmp ];
     doCheck = false;
