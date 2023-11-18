From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/95] perlPackages.TestDifferences: 0.70 -> 0.71
Date: Sat, 18 Nov 2023 21:37:21 +0000
Message-ID: <268374.patch.0b6a57d8f9a5@nixpkgs.nixlore.dev>
In-Reply-To: <268374@nixpkgs.nixlore.dev>
References: <268374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268374/commits/0b6a57d8f9a50adf6238922216fae432397e255d
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index d3055bdaf2c6..f1c63e77f4b2 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -24900,10 +24900,10 @@ with self; {
 
   TestDifferences = buildPerlPackage {
     pname = "Test-Differences";
-    version = "0.70";
+    version = "0.71";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DC/DCANTRELL/Test-Differences-0.70.tar.gz";
-      hash = "sha256-vuG1GGqpuif+0r8bBnRSDQvQzQUdkTOH+QhsH5SlaFQ=";
+      url = "mirror://cpan/authors/id/D/DC/DCANTRELL/Test-Differences-0.71.tar.gz";
+      hash = "sha256-ysFqVs2EOwgJ5bSRmdYNdajbrXypoIOA2/P1zDqqONk=";
     };
     propagatedBuildInputs = [ CaptureTiny TextDiff ];
     meta = {
