From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/95] perlPackages.CPANChanges: 0.400002 -> 0.500002
Date: Sat, 18 Nov 2023 21:36:49 +0000
Message-ID: <268374.patch.f12c75dc1828@nixpkgs.nixlore.dev>
In-Reply-To: <268374@nixpkgs.nixlore.dev>
References: <268374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268374/commits/f12c75dc1828a3f32ce1e1cf614e01fd267a894e
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2ade632b1f5a..b7cd5750f654 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -4789,10 +4789,10 @@ with self; {
 
   CPANChanges = buildPerlPackage {
     pname = "CPAN-Changes";
-    version = "0.400002";
+    version = "0.500002";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/H/HA/HAARG/CPAN-Changes-0.400002.tar.gz";
-      hash = "sha256-Ae7eqQ0HRoy1jkpQv6O7HU7tqQc1lq3REY/DWRU6vo0=";
+      url = "mirror://cpan/authors/id/H/HA/HAARG/CPAN-Changes-0.500002.tar.gz";
+      hash = "sha256-/CNyw3i52JANZBMae5wq407lHeAubnyiAMmyvjU3fk4=";
     };
     meta = {
       description = "Read and write Changes files";
