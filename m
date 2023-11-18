From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 76/95] perlPackages.Minion: 10.26 -> 10.28
Date: Sat, 18 Nov 2023 21:38:02 +0000
Message-ID: <268374.patch.5c88c32ce506@nixpkgs.nixlore.dev>
In-Reply-To: <268374@nixpkgs.nixlore.dev>
References: <268374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268374/commits/5c88c32ce5066f57b21755cd48e7b2bc132a7955
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index e5ab80006925..01224ec8b627 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -15865,10 +15865,10 @@ with self; {
 
   Minion = buildPerlPackage {
     pname = "Minion";
-    version = "10.26";
+    version = "10.28";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SR/SRI/Minion-10.26.tar.gz";
-      hash = "sha256-AMV6OrkJ8p/IxXfrBbe87eKWHmcnJ1tirKt0lA0Mw6A=";
+      url = "mirror://cpan/authors/id/S/SR/SRI/Minion-10.28.tar.gz";
+      hash = "sha256-C9d00vQrNqXhKTzT1SQe019F6wQVmUmOKNbwD2rpENU=";
     };
     propagatedBuildInputs = [ Mojolicious YAMLLibYAML ];
     meta = {
