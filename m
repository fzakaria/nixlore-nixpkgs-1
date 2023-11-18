From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/95] perlPackages.CGIFast: 2.16 -> 2.17
Date: Sat, 18 Nov 2023 21:36:48 +0000
Message-ID: <268374.patch.925767a1ebab@nixpkgs.nixlore.dev>
In-Reply-To: <268374@nixpkgs.nixlore.dev>
References: <268374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268374/commits/925767a1ebab57dd06d6bc62c35ba1ec5a951cd9
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 8a13ae034752..2ade632b1f5a 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -3164,10 +3164,10 @@ with self; {
 
   CGIFast = buildPerlPackage {
     pname = "CGI-Fast";
-    version = "2.16";
+    version = "2.17";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/L/LE/LEEJO/CGI-Fast-2.16.tar.gz";
-      hash = "sha256-AiPX+RuAA3ud/183NgZAtx9dyNvZiaBZPV0i8/c8s9Q=";
+      url = "mirror://cpan/authors/id/L/LE/LEEJO/CGI-Fast-2.17.tar.gz";
+      hash = "sha256-ivo6j/+OsbKdZG7RiKLMiJsZ1aD7OqXdrVCMywx5vfI=";
     };
     propagatedBuildInputs = [ CGI FCGI ];
     doCheck = false;
