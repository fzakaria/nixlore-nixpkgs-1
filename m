From: "Hendrik Sokolowski" <hensoko@gssws.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sysstat: add iostat as mainProgram
Date: Mon, 28 Oct 2024 11:03:55 +0000
Message-ID: <351861.patch.300edfda4034@nixpkgs.nixlore.dev>
In-Reply-To: <351861@nixpkgs.nixlore.dev>
References: <351861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351861/commits/300edfda4034ea2552ddac3c883d30ebdd6f4c67
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f251273e4174dfd2b500b7691ac85416af174a36)
---
 pkgs/os-specific/linux/sysstat/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/sysstat/default.nix b/pkgs/os-specific/linux/sysstat/default.nix
index 038e0375f5bb..566746fe8bc4 100644
--- a/pkgs/os-specific/linux/sysstat/default.nix
+++ b/pkgs/os-specific/linux/sysstat/default.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
   patches = [ ./install.patch ];
 
   meta = {
+    mainProgram = "iostat";
     homepage = "http://sebastien.godard.pagesperso-orange.fr/";
     description = "A collection of performance monitoring tools for Linux (such as sar, iostat and pidstat)";
     license = lib.licenses.gpl2Plus;
