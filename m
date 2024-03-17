From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/72] freebsd.bin: remove dead code
Date: Sun, 17 Mar 2024 07:48:15 +0000
Message-ID: <296581.patch.3c28dd70508e@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/3c28dd70508e135b6af2b8d33e9072a294fb0c40
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/by-name/bin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/freebsd/by-name/bin.nix b/pkgs/os-specific/bsd/freebsd/by-name/bin.nix
index 689b4906ca20..7d8c09a68a6d 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/bin.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/bin.nix
@@ -2,7 +2,7 @@
 mkDerivation {
   pname = "bins";
   path = "bin";
-  extraPaths = [/*"sbin" "usr.bin" "usr.sbin"*/ "sys/conf" "sys/sys/param.h" "contrib/sendmail" "contrib/tcsh" "usr.bin/printf" "lib/libsm"];
+  extraPaths = [ "sys/conf" "sys/sys/param.h" "contrib/sendmail" "contrib/tcsh" "usr.bin/printf" "lib/libsm" ];
   buildInputs = [libjail libmd libnetbsd libcapsicum libcasper libelf libxo libncurses-tinfo libedit libkvm];
   nativeBuildInputs = [
     buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
