From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] perlPackages.ExtUtilsHasCompiler: init at 0.025
Date: Thu, 08 Aug 2024 17:11:57 +0000
Message-ID: <333265.patch.fa3adb9c8257@nixpkgs.nixlore.dev>
In-Reply-To: <333265@nixpkgs.nixlore.dev>
References: <333265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333265/commits/fa3adb9c82571782e76b75d9b2299033787f3d57
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 5ef87ddac920..645d32fbb43c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -9217,6 +9217,19 @@ with self; {
     };
   };
 
+  ExtUtilsHasCompiler = buildPerlPackage {
+    pname = "ExtUtils-HasCompiler";
+    version = "0.025";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/L/LE/LEONT/ExtUtils-HasCompiler-0.025.tar.gz";
+      hash = "sha256-AuHnJ13wBoLTyo6hwnowWR1t0Is+OGXAlYr66RFjWmY=";
+    };
+    meta = {
+      description = "Check for the presence of a compiler";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   ExtUtilsHelpers = buildPerlPackage {
     pname = "ExtUtils-Helpers";
     version = "0.026";
