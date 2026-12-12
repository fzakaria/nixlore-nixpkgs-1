From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] cinnamon-screensaver: 6.8.1 -> 6.8.2
Date: Sat, 12 Dec 2026 15:41:59 +0000
Message-ID: <601406.patch.064b607fbbdf@nixpkgs.nixlore.dev>
In-Reply-To: <601406@nixpkgs.nixlore.dev>
References: <601406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601406/commits/064b607fbbdf27cf121c742fc776dfc0b298d0ed
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/cinnamon-screensaver/compare/6.8.1...6.8.2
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
