From: "Achmad Fathoni" <fathoni.id@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] follow @pbsds review
Date: Fri, 12 Jul 2024 06:38:02 +0000
Message-ID: <326489.patch.2e3023cf4a03@nixpkgs.nixlore.dev>
In-Reply-To: <326489@nixpkgs.nixlore.dev>
References: <326489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326489/commits/2e3023cf4a030fdd6653bac254b8fbcf58fc842d
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/epson-escpr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ep/epson-escpr/package.nix b/pkgs/by-name/ep/epson-escpr/package.nix
index 7ddfc792b5df..e57f8b99113d 100644
--- a/pkgs/by-name/ep/epson-escpr/package.nix
+++ b/pkgs/by-name/ep/epson-escpr/package.nix
@@ -21,7 +21,7 @@ in stdenv.mkDerivation rec {
 
   patches = [ ./cups-filter-ppd-dirs.patch ];
 
-  buildInputs = [ cups ];
+  buildInputs = [ cups rpm cpio ];
 
   unpackPhase = ''
     runHook preUnpack
@@ -34,7 +34,7 @@ in stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    homepage = "https://download.ebz.epson.net/dsc/du/02/DriverDownloadInfo.do?LG2=EN&CN2=&DSCMI=156882&DSCCHK=031e5c220930be9458438571a1fdeedb7dfcb8a6";
+    homepage = "http://download.ebz.epson.net/dsc/search/01/search";
     description = "ESC/P-R Driver (generic driver)";
     longDescription = ''
       Epson Inkjet Printer Driver (ESC/P-R) for Linux and the
