From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/95] perlPackages.Encode: 3.19 -> 3.20
Date: Sat, 18 Nov 2023 21:36:59 +0000
Message-ID: <268374.patch.7d1d1afbb05f@nixpkgs.nixlore.dev>
In-Reply-To: <268374@nixpkgs.nixlore.dev>
References: <268374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268374/commits/7d1d1afbb05fb0ced02f088a89d7969b1dbade92
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index be92037c4ecd..bb4835233f47 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -8670,10 +8670,10 @@ with self; {
 
   Encode = buildPerlPackage {
     pname = "Encode";
-    version = "3.19";
+    version = "3.20";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DA/DANKOGAI/Encode-3.19.tar.gz";
-      hash = "sha256-kWP4SO72nk1MyIODl/CGH9nqft4AERfb2WlPjZUFLvU=";
+      url = "mirror://cpan/authors/id/D/DA/DANKOGAI/Encode-3.20.tar.gz";
+      hash = "sha256-ztj8BsVMBfInv9nbOMHtSKWilduJ9JfUKzNa+/H3NRc=";
     };
     meta = {
       description = "Character encodings in Perl";
