From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 84/95] perlPackages.PDL: 2.025 -> 2.084
Date: Sat, 18 Nov 2023 21:38:10 +0000
Message-ID: <268374.patch.0a6599c56a6d@nixpkgs.nixlore.dev>
In-Reply-To: <268374@nixpkgs.nixlore.dev>
References: <268374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268374/commits/0a6599c56a6d5e6eb30a56f5a39c3868fb196449
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 81983a6625a2..4366ef9ba9d7 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20259,10 +20259,10 @@ with self; {
 
   PDL = buildPerlPackage rec {
     pname = "PDL";
-    version = "2.025";
+    version = "2.084";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETJ/PDL-2.025.tar.gz";
-      hash = "sha256-G1oWfq0ndy2V2tJ/jrfQlRnSkVbu1TxvwUQVGUtaitY=";
+      url = "mirror://cpan/authors/id/E/ET/ETJ/PDL-2.084.tar.gz";
+      hash = "sha256-liVkOfOiUB/6k7PMfIytv5Gqv2y1+HRiSReDNlYAZGg=";
     };
     patchPhase = ''
       substituteInPlace perldl.conf \
