From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oxide-rs: rm xtask from cargoBuildFlags
Date: Wed, 30 Apr 2025 15:50:23 +0000
Message-ID: <403094.patch.4e8aa9eb29db@nixpkgs.nixlore.dev>
In-Reply-To: <403094@nixpkgs.nixlore.dev>
References: <403094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403094/commits/4e8aa9eb29dbb70bbdd2b00fa959450bd60dd055
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxide-rs/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ox/oxide-rs/package.nix b/pkgs/by-name/ox/oxide-rs/package.nix
index 63ad92dd75c0..4701b32edc63 100644
--- a/pkgs/by-name/ox/oxide-rs/package.nix
+++ b/pkgs/by-name/ox/oxide-rs/package.nix
@@ -38,7 +38,6 @@ rustPlatform.buildRustPackage rec {
 
   cargoBuildFlags = [
     "--package=oxide-cli"
-    "--package=xtask"
   ];
 
   cargoTestFlags = [
