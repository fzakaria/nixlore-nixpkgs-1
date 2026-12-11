From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinnamon-screensaver: 6.8.1 -> 6.8.2
Date: Fri, 11 Dec 2026 18:47:51 +0000
Message-ID: <600958.patch.1cc89f177738@nixpkgs.nixlore.dev>
In-Reply-To: <600958@nixpkgs.nixlore.dev>
References: <600958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600958/commits/1cc89f177738561a9c1c128ad4243832d7883630
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cinnamon-screensaver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cinnamon-screensaver/package.nix b/pkgs/by-name/ci/cinnamon-screensaver/package.nix
index 9db193173f14..07fe31ca4cdc 100644
--- a/pkgs/by-name/ci/cinnamon-screensaver/package.nix
+++ b/pkgs/by-name/ci/cinnamon-screensaver/package.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cinnamon-screensaver";
-  version = "6.8.1";
+  version = "6.8.2";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "cinnamon-screensaver";
     tag = finalAttrs.version;
-    hash = "sha256-boeCos+btHcCwdXYIspChIVzWqS+QDNLVet2K0/BuKk=";
+    hash = "sha256-fVdzgEbrqkf3rCI/Ew3X3Ni2yD6tz3FRn0RtfokOnFM=";
   };
 
   patches = [
