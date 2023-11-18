From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 92/95] perlPackages.TimeOut: 0.11 -> 0.24
Date: Sat, 18 Nov 2023 21:38:18 +0000
Message-ID: <268374.patch.3880af37ff65@nixpkgs.nixlore.dev>
In-Reply-To: <268374@nixpkgs.nixlore.dev>
References: <268374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268374/commits/3880af37ff655d0461c758051783a745c5b6751d
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index c4606a2af1a6..15e47f70fc64 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -27419,10 +27419,10 @@ with self; {
 
   TimeOut = buildPerlPackage {
     pname = "Time-Out";
-    version = "0.11";
+    version = "0.24";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PA/PATL/Time-Out-0.11.tar.gz";
-      hash = "sha256-k5baaY/UUtnOYNZCzaIQjxHyDtdsiWF3muEbiXroFdI=";
+      url = "mirror://cpan/authors/id/S/SV/SVW/Time-Out-0.24.tar.gz";
+      hash = "sha256-KDk7rrlDI2EyWVuhuHk6fGrN3qRMVTEzRHu240zSZc0=";
     };
     buildInputs = [ ExtUtilsMakeMakerCPANfile TestFatal TestNeeds ];
     propagatedBuildInputs = [ TryTiny ];
