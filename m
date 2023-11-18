From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 82/95] perlPackages.ObjectPad: 0.806 -> 0.807
Date: Sat, 18 Nov 2023 21:38:08 +0000
Message-ID: <268374.patch.62b980cf399a@nixpkgs.nixlore.dev>
In-Reply-To: <268374@nixpkgs.nixlore.dev>
References: <268374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268374/commits/62b980cf399a64f441cb58a4555cf1d05011b401
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 671d1c1affa9..6d2d8b5b1c5e 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -19488,10 +19488,10 @@ with self; {
 
   ObjectPad = buildPerlModule {
     pname = "Object-Pad";
-    version = "0.806";
+    version = "0.807";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PE/PEVANS/Object-Pad-0.806.tar.gz";
-      hash = "sha256-XKQIVwjZlhtVafPUljBKwI5TAUGiwxK8ooGseJcgR7k=";
+      url = "mirror://cpan/authors/id/P/PE/PEVANS/Object-Pad-0.807.tar.gz";
+      hash = "sha256-4YwOwW5LY5eLdFpELAEn5s6A/TqceEQT4LIGFc0FTSk=";
     };
     buildInputs = [ Test2Suite TestFatal TestRefcount ];
     perlPreHook = lib.optionalString stdenv.isDarwin "export LD=$CC";
