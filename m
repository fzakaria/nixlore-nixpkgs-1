From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/22] perlPackages.NetSSLeay: 1.92 -> 1.97_01 (prerelease)
Date: Thu, 10 Dec 2026 21:06:04 +0000
Message-ID: <600497.patch.2b8051d11346@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497/commits/2b8051d113460e5a561c40b0a3204bb429f41141
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210210604.AllUVXgrZ5Yn4H9RZpsbRXsEgjwgG5BxqFSL67cHpF8@z>

in order to get https://redirect.github.com/radiator-software/p5-net-ssleay/pull/553.

if the official 1.98 release we need isn't out in time, we can upgrade
to 1.96 and then apply that pr as a patch instead; fedora did the same.
or if someone looks and the prerelease isn't too bad, maybe it's okay to
stick to this. let's see where we are a bit down the line.
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 1f8a7aa70a55..e20d67687e87 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -26653,10 +26653,10 @@ with self;
 
   NetSSLeay = buildPerlPackage {
     pname = "Net-SSLeay";
-    version = "1.92";
+    version = "1.97_01";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CH/CHRISN/Net-SSLeay-1.92.tar.gz";
-      hash = "sha256-R8LyswDy5xYtcdaZ9jPdajWwYloAy9qMUKwBFEqTlqk=";
+      url = "mirror://cpan/authors/id/C/CH/CHRISN/Net-SSLeay-1.97_01.tar.gz";
+      hash = "sha256-G2Rj0KW3NuzaOTMQxeS9BVCDFJNxF7f0m0yQ7PGkbN4=";
     };
     buildInputs = [
       pkgs.openssl
