From: "SEKUN" <software@sekun.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.AppSqitch: 1.5.1 -> 1.5.2
Date: Mon, 14 Jul 2025 01:29:40 +0000
Message-ID: <424970.patch.1a816f1be18e@nixpkgs.nixlore.dev>
In-Reply-To: <424970@nixpkgs.nixlore.dev>
References: <424970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424970/commits/1a816f1be18ee1e95ecb6576394e3e3df63f7b3c
X-GitHub-Login: sekunho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index b12f50e790f2..0271f766f196 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -1398,11 +1398,11 @@ with self;
   };
 
   AppSqitch = buildPerlModule {
-    version = "1.5.1";
+    version = "1.5.2";
     pname = "App-Sqitch";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DW/DWHEELER/App-Sqitch-v1.5.1.tar.gz";
-      hash = "sha256-Fqo0j8Sedfj/ZQMfBiLUGSkyMhsFvWUYq5lkYYVy1pg=";
+      url = "mirror://cpan/authors/id/D/DW/DWHEELER/App-Sqitch-v1.5.2.tar.gz";
+      hash = "sha256-horqXNSz6uDPrKiXK546ag+PmYiEjVNazstJVbAovNE=";
     };
     buildInputs = [
       CaptureTiny
