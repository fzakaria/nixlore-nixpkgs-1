From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] fetchurl: use more canonical URLs for mirrors
Date: Tue, 20 May 2025 15:59:16 +0000
Message-ID: <409110.patch.2aa2962fdeac@nixpkgs.nixlore.dev>
In-Reply-To: <409110@nixpkgs.nixlore.dev>
References: <409110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409110/commits/2aa2962fdeac3641522bd1d7d06fea201b7e8465
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the links on the respective websites.
---
 pkgs/build-support/fetchurl/mirrors.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index b0c8559d26e3..cff297a635c7 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -18,7 +18,7 @@
 
   # Apache
   apache = [
-    "https://dlcdn.apache.org/"
+    "https://downloads.apache.org/"
     "https://www-eu.apache.org/dist/"
     "https://ftp.wayne.edu/apache/"
     "https://www.apache.org/dist/"
@@ -62,7 +62,7 @@
     "ftp://ftp.nluug.nl/mirror/languages/gcc/"
     "ftp://ftp.fu-berlin.de/unix/languages/gcc/"
     "ftp://ftp.irisa.fr/pub/mirrors/gcc.gnu.org/gcc/"
-    "ftp://gcc.gnu.org/pub/gcc/"
+    "https://gcc.gnu.org/pub/gcc/"
   ];
 
   # GNOME
@@ -277,7 +277,7 @@
 
   # X.org
   xorg = [
-    "https://xorg.freedesktop.org/releases/"
+    "https://www.x.org/releases/"
     "https://ftp.x.org/archive/"
   ];
 
@@ -286,7 +286,7 @@
   # Perl CPAN
   cpan = [
     "https://cpan.metacpan.org/"
-    "https://cpan.perl.org/"
+    "https://www.cpan.org/"
     "https://mirrors.kernel.org/CPAN/"
     "https://backpan.perl.org/" # for old releases
   ];
