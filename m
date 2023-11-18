From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/95] perlPackages.FutureIO: cleanups
Date: Sat, 18 Nov 2023 21:37:31 +0000
Message-ID: <268374.patch.97f3ff7f3e78@nixpkgs.nixlore.dev>
In-Reply-To: <268374@nixpkgs.nixlore.dev>
References: <268374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268374/commits/97f3ff7f3e78f562a4f068e834e113ab17f0ba9a
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2ec79cf754c4..cc86b00b777a 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -10549,7 +10549,7 @@ with self; {
       url = "mirror://cpan/authors/id/P/PE/PEVANS/Future-IO-0.15.tar.gz";
       hash = "sha256-Sk4clkrRw99gI3aHxRcKR5v+9bAweuAsY5EJb7Rp378=";
     };
-    buildInputs = [ TestFutureIOImpl ];
+    buildInputs = [ TestFutureIOImpl TestExpectAndCheck ];
     propagatedBuildInputs = [ Future StructDumb ];
     preCheck = "rm t/06connect.t"; # this test fails in sandbox
     meta = {
