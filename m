From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] loco-cli: 0.2.9 -> 0.12.0
Date: Mon, 06 Jan 2025 06:05:05 +0000
Message-ID: <371352.patch.afb67b211cbb@nixpkgs.nixlore.dev>
In-Reply-To: <371352@nixpkgs.nixlore.dev>
References: <371352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371352/commits/afb67b211cbb2cc77b709a112bf03f9a084a3a77
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://diff.rs/loco-cli/0.2.9/0.12.0

Changelog: https://github.com/loco-rs/loco/blob/master/CHANGELOG.md
---
 pkgs/by-name/lo/loco-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/loco-cli/package.nix b/pkgs/by-name/lo/loco-cli/package.nix
index 453877f87782..d711f150d130 100644
--- a/pkgs/by-name/lo/loco-cli/package.nix
+++ b/pkgs/by-name/lo/loco-cli/package.nix
@@ -5,14 +5,14 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "loco-cli";
-  version = "0.2.9";
+  version = "0.12.0";
 
   src = fetchCrate {
     inherit pname version;
-    hash = "sha256-AhL+k5XEf8m1pyOECTlPwALUG/ELJeACfV2kulxlzaA=";
+    hash = "sha256-4wEgPnkNEPM9Qi7SG/iw8xjhHs7esdwYs7dMGdAZ18c=";
   };
 
-  cargoHash = "sha256-BtunTti1cPbG1Qiv39tLdbXHM413UzsCckyqL5CJEUA=";
+  cargoHash = "sha256-Ww+DL+XbtEe2vdY7RqNePwQWRP5BSLyuhjwSg7uO0dI=";
 
   #Skip trycmd integration tests
   checkFlags = [ "--skip=cli_tests" ];
