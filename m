From: "Sachi King" <nakato@nakato.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rkbin: Include license in docs
Date: Wed, 07 Aug 2024 02:38:38 +0000
Message-ID: <332871.patch.fc62a67397e8@nixpkgs.nixlore.dev>
In-Reply-To: <332871@nixpkgs.nixlore.dev>
References: <332871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332871/commits/fc62a67397e8e16df29f9cf50c63dc8a4d018eeb
X-GitHub-Login: nakato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The license was not being included with the output.  Include the license
for good measure.
---
 pkgs/by-name/rk/rkbin/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rk/rkbin/package.nix b/pkgs/by-name/rk/rkbin/package.nix
index 2aad09d08bf0..0813255c4ceb 100644
--- a/pkgs/by-name/rk/rkbin/package.nix
+++ b/pkgs/by-name/rk/rkbin/package.nix
@@ -18,6 +18,7 @@ stdenv.mkDerivation {
   installPhase = ''
     mkdir $out
     mv bin doc $out/
+    cp LICENSE $out/doc/LICENSE
   '';
 
   passthru = {
