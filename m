From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 75/95] perlPackages.Minion: 10.25 -> 10.26
Date: Sat, 18 Nov 2023 21:38:01 +0000
Message-ID: <268374.patch.5f220214162c@nixpkgs.nixlore.dev>
In-Reply-To: <268374@nixpkgs.nixlore.dev>
References: <268374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268374/commits/5f220214162c6e3f600764f3d40bf9eae4587556
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index e18845bdbd22..e5ab80006925 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -15865,10 +15865,10 @@ with self; {
 
   Minion = buildPerlPackage {
     pname = "Minion";
-    version = "10.25";
+    version = "10.26";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SR/SRI/Minion-10.25.tar.gz";
-      hash = "sha256-C+CoN1N2iJ2gRgRpY4TAz5iyYh0mUNnrAwf25LlAra0=";
+      url = "mirror://cpan/authors/id/S/SR/SRI/Minion-10.26.tar.gz";
+      hash = "sha256-AMV6OrkJ8p/IxXfrBbe87eKWHmcnJ1tirKt0lA0Mw6A=";
     };
     propagatedBuildInputs = [ Mojolicious YAMLLibYAML ];
     meta = {
