From: "xosnrdev" <successxodev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargonode: 0.1.2 -> 0.1.3
Date: Thu, 09 Jan 2025 20:04:51 +0000
Message-ID: <372469.patch.f89da9cbf4f3@nixpkgs.nixlore.dev>
In-Reply-To: <372469@nixpkgs.nixlore.dev>
References: <372469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372469/commits/f89da9cbf4f341073bd96354b4840167b86181b6
X-GitHub-Login: xosnrdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/xosnrdev/cargonode/releases
---
 pkgs/by-name/ca/cargonode/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ca/cargonode/package.nix b/pkgs/by-name/ca/cargonode/package.nix
index 51fda0140d5c..f40f4401deff 100644
--- a/pkgs/by-name/ca/cargonode/package.nix
+++ b/pkgs/by-name/ca/cargonode/package.nix
@@ -3,21 +3,20 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
-  bzip2,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "cargonode";
-  version = "0.1.2";
+  version = "0.1.3";
 
   src = fetchFromGitHub {
     owner = "xosnrdev";
     repo = "cargonode";
     tag = version;
-    hash = "sha256-xzBLuQRyKmd9k0sbBFV5amtFWwKqXR0CEsRv8SHiJcQ=";
+    hash = "sha256-O5+wAM99m1rgQpwz36mkHEU/FvGnY6hBCKPMIGXCeCU=";
   };
 
-  cargoHash = "sha256-v+Fs2VJrpnIOk9nPRanYYChlR7WOfkXF1kbYOKjOUYc=";
+  cargoHash = "sha256-ZmWpqASh//iCg8blpbso3fhhqJzeOmxLXA1zyUobmwU=";
 
   checkFlags = [
     # Skip test that requires network access
@@ -35,7 +34,7 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Unified tooling for Node.js";
     mainProgram = "cargonode";
-    homepage = "https://github.com/xosnrdev/cargonode";
+    homepage = "https://github.com/xosnrdev/cargonode?tab=readme-ov-file#readme";
     changelog = "https://github.com/xosnrdev/cargonode/blob/${version}/CHANGELOG.md";
     license = with lib.licenses; [
       asl20 # or
