From: "Squamto" <25984337+Squamto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-it87: Update homepage to reflect new src repo
Date: Sun, 25 May 2025 17:59:20 +0000
Message-ID: <410874.patch.147c4599f97d@nixpkgs.nixlore.dev>
In-Reply-To: <410874@nixpkgs.nixlore.dev>
References: <410874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410874/commits/147c4599f97da52f24e5b47282ef53991df1c8e6
X-GitHub-Login: Squamto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The homepage was still the old unmaintained repo, which lead to confusion.
---
 pkgs/os-specific/linux/it87/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/it87/default.nix b/pkgs/os-specific/linux/it87/default.nix
index 030233fcc40d..a0f42ef1a909 100644
--- a/pkgs/os-specific/linux/it87/default.nix
+++ b/pkgs/os-specific/linux/it87/default.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Patched module for IT87xx superio chip sensors support";
-    homepage = "https://github.com/hannesha/it87";
+    homepage = "https://github.com/frankcrawford/it87";
     license = licenses.gpl2Plus;
     platforms = [
       "x86_64-linux"
