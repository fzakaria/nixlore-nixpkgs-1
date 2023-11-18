From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/95] perlPackages.ConfigTiny: 2.29 -> 2.30
Date: Sat, 18 Nov 2023 21:36:51 +0000
Message-ID: <268374.patch.1d94be3e0c6d@nixpkgs.nixlore.dev>
In-Reply-To: <268374@nixpkgs.nixlore.dev>
References: <268374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268374/commits/1d94be3e0c6dbbaa7e14105135f4160567b3b6a3
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index c7ec82b2556d..c7503d09cc2f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -4419,10 +4419,10 @@ with self; {
 
   ConfigTiny = buildPerlPackage {
     pname = "Config-Tiny";
-    version = "2.29";
+    version = "2.30";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RS/RSAVAGE/Config-Tiny-2.29.tgz";
-      hash = "sha256-PeebDqA6jWqT6dkSj+hF+1ViIrFGmaT28NXKBXrjMzs=";
+      url = "mirror://cpan/authors/id/R/RS/RSAVAGE/Config-Tiny-2.30.tgz";
+      hash = "sha256-svc0VhmzuOY23TnqAQcxydwr+48CK8vYauatF4ZuEQ0=";
     };
     buildInputs = [ TestPod ];
     meta = {
