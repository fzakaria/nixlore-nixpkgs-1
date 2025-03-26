From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroarch-assets: 1.20.0-unstable-2025-03-09 -> 1.20.0-unstable-2025-03-21
Date: Wed, 26 Mar 2025 22:41:11 +0000
Message-ID: <393531.patch.48948ed90ba0@nixpkgs.nixlore.dev>
In-Reply-To: <393531@nixpkgs.nixlore.dev>
References: <393531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393531/commits/48948ed90ba0033c5cc945b4a38e883554a1bf4a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroarch-assets/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/retroarch-assets/package.nix b/pkgs/by-name/re/retroarch-assets/package.nix
index 458076efca65..b83e69b63257 100644
--- a/pkgs/by-name/re/retroarch-assets/package.nix
+++ b/pkgs/by-name/re/retroarch-assets/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "retroarch-assets";
-  version = "1.20.0-unstable-2025-03-09";
+  version = "1.20.0-unstable-2025-03-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "retroarch-assets";
-    rev = "fb39cdde6dfaea2c98218d28c71b14afc632fa03";
-    hash = "sha256-2ytGtoci0xd10KrYGwMsGbXoT402DiokSVlCek8nhyI=";
+    rev = "818aca56efd784624a241a12936b5c0864e3ddd8";
+    hash = "sha256-14n9oQbvzl66pgWLMYEpAM7uJUH5e8a3xRCy5f1TFIw=";
   };
 
   makeFlags = [
