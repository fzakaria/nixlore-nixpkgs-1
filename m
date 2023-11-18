From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/95] perlPackages.DataClone: 0.004 -> 0.006
Date: Sat, 18 Nov 2023 21:37:42 +0000
Message-ID: <268374.patch.9ad984f18a26@nixpkgs.nixlore.dev>
In-Reply-To: <268374@nixpkgs.nixlore.dev>
References: <268374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268374/commits/9ad984f18a260990b5c57c37d3a8e8c46e51cd59
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index a7558c50bd2e..34232a632bf9 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -5797,10 +5797,10 @@ with self; {
 
   DataClone = buildPerlPackage {
     pname = "Data-Clone";
-    version = "0.004";
+    version = "0.006";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GF/GFUJI/Data-Clone-0.004.tar.gz";
-      hash = "sha256-L+XheYgqa5Jt/vChCLSiyHof+waJK88vuI5Mj0uEODw=";
+      url = "mirror://cpan/authors/id/I/IS/ISHIGAKI/Data-Clone-0.006.tar.gz";
+      hash = "sha256-uHRZVPDv9h77JVicwTtPKxsmzlrDYX1+iqOYFiZXlik=";
     };
     buildInputs = [ TestRequires ];
     patches = [
