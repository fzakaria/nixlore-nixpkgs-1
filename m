From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.waylib: 0.6.10-alpha -> 0.6.11
Date: Wed, 26 Feb 2025 02:09:01 +0000
Message-ID: <385151.patch.a68743444176@nixpkgs.nixlore.dev>
In-Reply-To: <385151@nixpkgs.nixlore.dev>
References: <385151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385151/commits/a68743444176cdc9bca2dfe307c8a6ec53f7c746
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/waylib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/waylib/default.nix b/pkgs/development/libraries/waylib/default.nix
index 157d021e10c6..67a064ead009 100644
--- a/pkgs/development/libraries/waylib/default.nix
+++ b/pkgs/development/libraries/waylib/default.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "waylib";
-  version = "0.6.10-alpha";
+  version = "0.6.11";
 
   src = fetchFromGitHub {
     owner = "vioken";
     repo = "waylib";
     rev = finalAttrs.version;
-    hash = "sha256-cs4nPYMIOppVuna5qBbgGtPdmVhMrhKkVG7L09NmB/U=";
+    hash = "sha256-foq+92wauZyR72pDdOiL0X0M88YNWgsr1VfUI9Jslf8=";
   };
 
   depsBuildBuild = [
