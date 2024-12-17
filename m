From: "Bryan Gardiner" <bog@khumba.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] linuxPackages.system76-acpi: drop khumba from maintainers
Date: Tue, 17 Dec 2024 06:44:12 +0000
Message-ID: <365789.patch.2e3a199b85fc@nixpkgs.nixlore.dev>
In-Reply-To: <365789@nixpkgs.nixlore.dev>
References: <365789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365789/commits/2e3a199b85fc43877885c39d27fa126a28912815
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/system76-acpi/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/system76-acpi/default.nix b/pkgs/os-specific/linux/system76-acpi/default.nix
index 2df682506c38..55935adc3dda 100644
--- a/pkgs/os-specific/linux/system76-acpi/default.nix
+++ b/pkgs/os-specific/linux/system76-acpi/default.nix
@@ -35,7 +35,6 @@ stdenv.mkDerivation {
   '';
 
   meta = with lib; {
-    maintainers = [ maintainers.khumba ];
     license = [ licenses.gpl2Only ];
     platforms = [
       "i686-linux"
