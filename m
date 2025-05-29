From: "A Frederick Christensen" <fauxmight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webull-desktop: 8.2.0 -> 8.9.0
Date: Thu, 29 May 2025 03:45:39 +0000
Message-ID: <411957.patch.4040e3de4816@nixpkgs.nixlore.dev>
In-Reply-To: <411957@nixpkgs.nixlore.dev>
References: <411957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411957/commits/4040e3de481645003e12037fa499e40748ddcad4
X-GitHub-Login: fauxmight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webull-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/webull-desktop/package.nix b/pkgs/by-name/we/webull-desktop/package.nix
index ca1a86fd1f43..edfa1df37f61 100644
--- a/pkgs/by-name/we/webull-desktop/package.nix
+++ b/pkgs/by-name/we/webull-desktop/package.nix
@@ -22,11 +22,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "webull-desktop";
-  version = "8.2.0";
+  version = "8.9.0";
 
   src = fetchurl {
-    url = "https://u1sweb.webullfintech.com/us/Webull%20Desktop_8.2.0_800200_global_x64signed.deb";
-    hash = "sha256-/KVY6I9gYWWZSJhsTW5GECCeOsx+6XAVIRpghlJUK4k=";
+    url = "https://u1sweb.webullfintech.com/us/Webull%20Desktop_8.9.0_80009000_global_x64signed.deb";
+    hash = "sha256-brt5EXUE9g72vN2Kx9/jf4P/lkVfWLsbzJIf13phgdI=";
   };
 
   nativeBuildInputs = [
