From: "iivusly" <52052910+iivusly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xld: 20240511 -> 20250302
Date: Fri, 06 Jun 2025 17:26:17 +0000
Message-ID: <414557.patch.bff4b0564286@nixpkgs.nixlore.dev>
In-Reply-To: <414557@nixpkgs.nixlore.dev>
References: <414557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414557/commits/bff4b05642863048ba1f706cfbfe68b57ac233a1
X-GitHub-Login: iivusly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xld/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xl/xld/package.nix b/pkgs/by-name/xl/xld/package.nix
index 54941de427c3..e8469d896299 100644
--- a/pkgs/by-name/xl/xld/package.nix
+++ b/pkgs/by-name/xl/xld/package.nix
@@ -11,11 +11,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "xld";
-  version = "20240511";
+  version = "20250302";
 
   src = fetchurl {
     url = "mirror://sourceforge/xld/xld-${finalAttrs.version}.dmg";
-    hash = "sha256-8xfjAWgtSdbD8gGlkGzT8QRz7egIf4PE/rFsFEDX0+c=";
+    hash = "sha256-ADKlRw6k4yoRo1uAd+v0mGECiR+OuCdDCU8sZiGtius=";
   };
 
   buildInputs = [ undmg ];
