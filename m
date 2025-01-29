From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vboot_reference: add jmbaur as maintainer
Date: Wed, 29 Jan 2025 01:28:28 +0000
Message-ID: <377663.patch.356c16f98487@nixpkgs.nixlore.dev>
In-Reply-To: <377663@nixpkgs.nixlore.dev>
References: <377663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377663/commits/356c16f9848761a01f564c37d70f58761cd5aa5c
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vb/vboot_reference/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vb/vboot_reference/package.nix b/pkgs/by-name/vb/vboot_reference/package.nix
index cbe094300214..3c9ffbf9a881 100644
--- a/pkgs/by-name/vb/vboot_reference/package.nix
+++ b/pkgs/by-name/vb/vboot_reference/package.nix
@@ -56,10 +56,10 @@ stdenv.mkDerivation {
     cp -r tests/devkeys* $out/share/vboot/
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Chrome OS partitioning and kernel signing tools";
-    license = licenses.bsd3;
-    platforms = platforms.linux;
-    maintainers = [ ];
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.jmbaur ];
   };
 }
