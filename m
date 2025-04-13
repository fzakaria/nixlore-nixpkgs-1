From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruffle: 0-nightly-2025-04-03 -> 0-nightly-2025-04-13
Date: Sun, 13 Apr 2025 07:06:06 +0000
Message-ID: <398290.patch.dd2f4a7144ee@nixpkgs.nixlore.dev>
In-Reply-To: <398290@nixpkgs.nixlore.dev>
References: <398290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398290/commits/dd2f4a7144ee044e6ec2720a3a5211de7cd51d90
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/ruffle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index 7330bb888093..7d13f7c42fe3 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -23,17 +23,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ruffle";
-  version = "0-nightly-2025-04-03";
+  version = "0-nightly-2025-04-13";
 
   src = fetchFromGitHub {
     owner = "ruffle-rs";
     repo = "ruffle";
     tag = lib.strings.removePrefix "0-" finalAttrs.version;
-    hash = "sha256-qhHX+ZnVZOsyzapbvTl/86LM9/GUd+/IkRdVXkmiNT4=";
+    hash = "sha256-qcTTQjNuYU7FFSZSj4UQ591iCmVBx6ogJrfRpucN+eg=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-VDVm6CRq1x2ZZCgz96pvtCwwhq1igWYF3/55ECrwPxg=";
+  cargoHash = "sha256-yIvGAcEuY2H9lQaJ4B2OfgbZWmzL4DqEkOVk5ZGgIK8=";
   cargoBuildFlags = lib.optional withRuffleTools "--workspace";
 
   env =
