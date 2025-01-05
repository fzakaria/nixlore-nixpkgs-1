From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] perlPackages.maatkit: update homepage
Date: Sun, 05 Jan 2025 18:12:16 +0000
Message-ID: <371209.patch.63ac80d747ef@nixpkgs.nixlore.dev>
In-Reply-To: <371209@nixpkgs.nixlore.dev>
References: <371209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371209/commits/63ac80d747ef77daa0559f55c53dd83149e7f900
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/perl-modules/maatkit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/perl-modules/maatkit/default.nix b/pkgs/development/perl-modules/maatkit/default.nix
index 7a0ad7bae4b7..f6793b9bb4a5 100644
--- a/pkgs/development/perl-modules/maatkit/default.nix
+++ b/pkgs/development/perl-modules/maatkit/default.nix
@@ -43,6 +43,6 @@ buildPerlPackage {
       growing variety of other databases and technologies.
     '';
     license = licenses.gpl2Plus;
-    homepage = "http://www.maatkit.org/";
+    homepage = "https://code.google.com/archive/p/maatkit/";
   };
 }
