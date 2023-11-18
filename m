From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/95] perlPackages.CPANChanges: cleanups
Date: Sat, 18 Nov 2023 21:37:27 +0000
Message-ID: <268374.patch.2d85e1e5bc01@nixpkgs.nixlore.dev>
In-Reply-To: <268374@nixpkgs.nixlore.dev>
References: <268374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268374/commits/2d85e1e5bc013f051877ee9bdc40545dacb4145c
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 22557ef4af7e..5d699d0d47c2 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -4794,6 +4794,7 @@ with self; {
       url = "mirror://cpan/authors/id/H/HA/HAARG/CPAN-Changes-0.500002.tar.gz";
       hash = "sha256-/CNyw3i52JANZBMae5wq407lHeAubnyiAMmyvjU3fk4=";
     };
+    propagatedBuildInputs = [ ModuleRuntime Moo SubQuote TypeTiny ];
     meta = {
       description = "Read and write Changes files";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
