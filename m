From: "Hendrik Sokolowski" <hensoko@gssws.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sysstat: add iostat as mainProgram
Date: Fri, 25 Oct 2024 20:00:58 +0000
Message-ID: <351266.patch.6800d623acb1@nixpkgs.nixlore.dev>
In-Reply-To: <351266@nixpkgs.nixlore.dev>
References: <351266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351266/commits/6800d623acb1852f31e4c0a5eedb424861edf268
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sysstat/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/sysstat/default.nix b/pkgs/os-specific/linux/sysstat/default.nix
index 3d6e6528d2c5..ea37545672ed 100644
--- a/pkgs/os-specific/linux/sysstat/default.nix
+++ b/pkgs/os-specific/linux/sysstat/default.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
   patches = [ ./install.patch ];
 
   meta = {
+    mainProgram = "iostat";
     homepage = "http://sebastien.godard.pagesperso-orange.fr/";
     description = "Collection of performance monitoring tools for Linux (such as sar, iostat and pidstat)";
     license = lib.licenses.gpl2Plus;
