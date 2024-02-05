From: "pathetic_lynx" <pathetic_lynx@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] perlPackages.GeometryAffineTransform: init at 1.4
Date: Mon, 05 Feb 2024 18:53:16 +0000
Message-ID: <286549.patch.71b0dafb5009@nixpkgs.nixlore.dev>
In-Reply-To: <286549@nixpkgs.nixlore.dev>
References: <286549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286549/commits/71b0dafb50098b590a8383fedfb856258f5f79f0
X-GitHub-Login: pathetic-lynx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 45bbcc66703f..c6906056bbc9 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -10821,6 +10821,19 @@ with self; {
     };
   };
 
+  GeometryAffineTransform = buildPerlPackage {
+    pname = "Geometry-AffineTransform";
+    version = "1.4";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/L/LI/LIYANAGE/Geometry-AffineTransform-1.4.tar.gz";
+      sha256 = "2da85aca9da4dd62b51fdaa686e5683fbe8708ba0c7fb1e41fbebbed599442e4";
+    };
+    meta = {
+      description = "Affine Transformation to map 2D coordinates to other 2D coordinates";
+    };
+    propagatedBuildInputs = [ TestClass ];
+  };
+
   GetoptArgvFile = buildPerlPackage {
     pname = "Getopt-ArgvFile";
     version = "1.11";
