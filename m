From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 90/95] perlPackages.TextCSV: 2.03 -> 2.04
Date: Sat, 18 Nov 2023 21:38:16 +0000
Message-ID: <268374.patch.e64b76104913@nixpkgs.nixlore.dev>
In-Reply-To: <268374@nixpkgs.nixlore.dev>
References: <268374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268374/commits/e64b76104913b4cba286ea918ca96f3916647c08
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 1aeac83a9dce..5f5534d9e12f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -26407,10 +26407,10 @@ with self; {
 
   TextCSV = buildPerlPackage {
     pname = "Text-CSV";
-    version = "2.03";
+    version = "2.04";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/I/IS/ISHIGAKI/Text-CSV-2.03.tar.gz";
-      hash = "sha256-SLvOnyNJNaiFlWGOBN0UFigkbWUPKnJgJN8cE34LZfs=";
+      url = "mirror://cpan/authors/id/I/IS/ISHIGAKI/Text-CSV-2.04.tar.gz";
+      hash = "sha256-T4ASLk6gsFB5ytST44ZWQDDxjI17H5r1Yd+GmFplP+M=";
     };
     meta = {
       description = "Comma-separated values manipulator (using XS or PurePerl)";
