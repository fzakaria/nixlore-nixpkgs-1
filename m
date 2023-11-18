From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/95] perlPackages.TextMultiMarkdown: 1.001 -> 1.002
Date: Sat, 18 Nov 2023 21:37:23 +0000
Message-ID: <268374.patch.3e6cf27cda52@nixpkgs.nixlore.dev>
In-Reply-To: <268374@nixpkgs.nixlore.dev>
References: <268374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268374/commits/3e6cf27cda52641d77fbac83b36170886328b741
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index fd3e9b0e276c..305605ab9d33 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -26693,10 +26693,10 @@ with self; {
 
   TextMultiMarkdown = buildPerlPackage {
     pname = "Text-MultiMarkdown";
-    version = "1.001";
+    version = "1.002";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BD/BDFOY/Text-MultiMarkdown-1.001.tar.gz";
-      hash = "sha256-UB1ErH2lSUSZzqhR6bL7UlOAgLDB6TYjDIwm1n4EhDM=";
+      url = "mirror://cpan/authors/id/B/BD/BDFOY/Text-MultiMarkdown-1.002.tar.gz";
+      hash = "sha256-yzVbO1pGt8oGGU1+iJ1ZPg8gnmm7eMyTPV5/hci0tnc=";
     };
     buildInputs = [ ListMoreUtils TestException ];
     propagatedBuildInputs = [ HTMLParser TextMarkdown ];
