From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 89/95] perlPackages.TestSimple13: 1.302195 -> 1.302198
Date: Sat, 18 Nov 2023 21:38:15 +0000
Message-ID: <268374.patch.e765e2ff7917@nixpkgs.nixlore.dev>
In-Reply-To: <268374@nixpkgs.nixlore.dev>
References: <268374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268374/commits/e765e2ff7917c1f9d34c915d2ad0ee2faf80daaa
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 4d7c5274ee89..1aeac83a9dce 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -25962,10 +25962,10 @@ with self; {
 
   TestSimple13 = buildPerlPackage {
     pname = "Test-Simple";
-    version = "1.302195";
+    version = "1.302198";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/EX/EXODIST/Test-Simple-1.302195.tar.gz";
-      hash = "sha256-s5C7I1kuC5Rsla27PDCxG8Y0ooayhHvmEa2SnFfjmmw=";
+      url = "mirror://cpan/authors/id/E/EX/EXODIST/Test-Simple-1.302198.tar.gz";
+      hash = "sha256-HcB7z/0j5JmDQzyUjePj83fm6Emtf+NDLHF/p4ICT6o=";
     };
     meta = {
       description = "Basic utilities for writing tests";
