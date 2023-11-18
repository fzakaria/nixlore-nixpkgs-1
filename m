From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/95] perlPackages.EncodeJIS2K: 0.03 -> 0.05
Date: Sat, 18 Nov 2023 21:37:00 +0000
Message-ID: <268374.patch.eee75009c77c@nixpkgs.nixlore.dev>
In-Reply-To: <268374@nixpkgs.nixlore.dev>
References: <268374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268374/commits/eee75009c77ce98026f44e6b4c7e13d61f8c4fab
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index bb4835233f47..8415c7358a1b 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -8757,10 +8757,10 @@ with self; {
 
   EncodeJIS2K = buildPerlPackage {
     pname = "Encode-JIS2K";
-    version = "0.03";
+    version = "0.05";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DA/DANKOGAI/Encode-JIS2K-0.03.tar.gz";
-      hash = "sha256-HshNcts53rTa1vypWs/MIQM/RaJNNHwg+aGmlolsNcw=";
+      url = "mirror://cpan/authors/id/D/DA/DANKOGAI/Encode-JIS2K-0.05.tar.gz";
+      hash = "sha256-Ai8fPWhpdCs3GMJ7/MpvfJas7/rAoiZ9FAu/ZT18CsI=";
     };
     outputs = [ "out" ];
     meta = {
