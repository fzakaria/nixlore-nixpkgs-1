From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnustep-make: 2.9.2 -> 2.9.3
Date: Tue, 11 Feb 2025 12:57:20 +0000
Message-ID: <381151.patch.f2a397ef7bee@nixpkgs.nixlore.dev>
In-Reply-To: <381151@nixpkgs.nixlore.dev>
References: <381151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381151/commits/f2a397ef7bee5f2067b9f3dec6efc982304dea8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-make/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnustep-make/package.nix b/pkgs/by-name/gn/gnustep-make/package.nix
index 66fe1c42b1b3..03b0ead9f25b 100644
--- a/pkgs/by-name/gn/gnustep-make/package.nix
+++ b/pkgs/by-name/gn/gnustep-make/package.nix
@@ -8,11 +8,11 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "gnustep-make";
-  version = "2.9.2";
+  version = "2.9.3";
 
   src = fetchurl {
     url = "ftp://ftp.gnustep.org/pub/gnustep/core/gnustep-make-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-9UDfnw4drrPSOwjhSyBLKkbx0KQAXLFxyVMjQTgG5OE=";
+    sha256 = "sha256-k8oyC3BieevKU3YNqJ1MPyu8VH9HI5ZxQKNDRtnwTCQ=";
   };
 
   configureFlags = [
