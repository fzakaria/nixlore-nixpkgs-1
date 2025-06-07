From: "DeftDawg" <deftdawg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.IOPty: 1.16 -> 1.20
Date: Sat, 07 Jun 2025 10:37:21 +0000
Message-ID: <414715.patch.c320d509035e@nixpkgs.nixlore.dev>
In-Reply-To: <414715@nixpkgs.nixlore.dev>
References: <414715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414715/commits/c320d509035ec6eeaff069942f3fd46e625a24c1
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 56bfd093fdd4..43a2f6db3d2e 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -12881,10 +12881,10 @@ with self; {
 
   IOPty = buildPerlModule {
     pname = "IO-Pty";
-    version = "1.16";
+    version = "1.20";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TO/TODDR/IO-Tty-1.16.tar.gz";
-      hash = "sha256-jxoJwHBzitxpXfkD8uf3QwjdjZkbkUwLw5Cg5gISlN0=";
+      url = "mirror://cpan/authors/id/T/TO/TODDR/IO-Tty-1.20.tar.gz";
+      hash = "sha256-sVMJ/IViOJMonLmyuI36ntHmkVa3XymThVOkW+bXMK8=";
     };
     buildPhase = "make";
     checkPhase = "make test";
