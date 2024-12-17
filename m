From: "Bryan Gardiner" <bog@khumba.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] linuxPackages.system76-io: drop khumba from maintainers
Date: Tue, 17 Dec 2024 06:44:13 +0000
Message-ID: <365789.patch.5b5b2561f0d6@nixpkgs.nixlore.dev>
In-Reply-To: <365789@nixpkgs.nixlore.dev>
References: <365789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365789/commits/5b5b2561f0d6fa1106b40c22b42b5d281ca0aa3c
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/system76-io/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/system76-io/default.nix b/pkgs/os-specific/linux/system76-io/default.nix
index 257c56d59d72..708eb6f80208 100644
--- a/pkgs/os-specific/linux/system76-io/default.nix
+++ b/pkgs/os-specific/linux/system76-io/default.nix
@@ -33,10 +33,7 @@ stdenv.mkDerivation {
   '';
 
   meta = {
-    maintainers = with lib.maintainers; [
-      khumba
-      ahoneybun
-    ];
+    maintainers = with lib.maintainers; [ ahoneybun ];
     license = lib.licenses.gpl2Plus;
     platforms = [
       "i686-linux"
