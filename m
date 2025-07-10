From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_git:_2.49.0_=E2=86=92_2.49.1_Release_notes:_https:/?= =?utf-8?q?/github.com/git/git/blob/v2.49.1/Documentation/RelNotes/2.49.1.?= =?utf-8?q?txt_Fixes:_CVE-2025-27613,_CVE-2025-27614,_CVE-2025-46334,_CVE-?= =?utf-8?q?2025-46835,_CVE-2025-48384,_CVE-2025-48385,_CVE-2025-48386?=
Date: Thu, 10 Jul 2025 17:36:42 +0000
Message-ID: <424112.patch.8219b55be777@nixpkgs.nixlore.dev>
In-Reply-To: <424112@nixpkgs.nixlore.dev>
References: <424112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424112/commits/8219b55be7772c55e5e8b2680ccaaa7f666039cf
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/git/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index 962b8955c2ee..6b977bf34911 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -60,7 +60,7 @@ assert sendEmailSupport -> perlSupport;
 assert svnSupport -> perlSupport;
 
 let
-  version = "2.49.0";
+  version = "2.49.1";
   svn = subversionClient.override { perlBindings = perlSupport; };
   gitwebPerlLibs = with perlPackages; [
     CGI
@@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
         }.tar.xz"
       else
         "https://www.kernel.org/pub/software/scm/git/git-${version}.tar.xz";
-    hash = "sha256-YYGQz1kLfp9sEfkfI7HSZ82Yw6szuFBBbYdY+LWoVig=";
+    hash = "sha256-MQgx3pZ/HIxej/VfkoB96on4PcPT0qXRbCCb0Box3vE=";
   };
 
   outputs = [ "out" ] ++ lib.optional withManual "doc";
