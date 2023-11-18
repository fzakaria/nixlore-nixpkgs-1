From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/95] perlPackages.ENVUtil: 0.03 -> 0.04
Date: Sat, 18 Nov 2023 21:37:45 +0000
Message-ID: <268374.patch.7a06cc785c56@nixpkgs.nixlore.dev>
In-Reply-To: <268374@nixpkgs.nixlore.dev>
References: <268374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268374/commits/7a06cc785c568b20ab1da572dc677fd73dcf16da
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 0c71ebc4d8f0..eec56cc777ae 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -8876,10 +8876,10 @@ with self; {
 
   ENVUtil = buildPerlPackage {
     pname = "ENV-Util";
-    version = "0.03";
+    version = "0.04";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GA/GARU/ENV-Util-0.03.tar.gz";
-      hash = "sha256-B1574ehSxD6wiGYvr978FS9O9WyEPB4F2QDaGQb3P60=";
+      url = "mirror://cpan/authors/id/G/GA/GARU/ENV-Util-0.04.tar.gz";
+      hash = "sha256-juQ5ezdjQdgZHBCl1FayBK4o1yIoq4D/fVeLB4oSrmg=";
     };
     meta = {
       description = "Parse prefixed environment variables and dotnev (.env) files into Perl";
