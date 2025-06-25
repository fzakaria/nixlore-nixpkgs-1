From: "Ifiok Jr." <ifiokotung@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gel: 7.3.0 -> 7.7.0
Date: Wed, 25 Jun 2025 03:22:55 +0000
Message-ID: <419762.patch.ee6739c28d9f@nixpkgs.nixlore.dev>
In-Reply-To: <419762@nixpkgs.nixlore.dev>
References: <419762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419762/commits/ee6739c28d9fd1d8541e6d650107bbde0d08d3fd
X-GitHub-Login: ifiokjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/geldata/gel-cli/releases/tag/v7.7.0
---
 pkgs/by-name/ge/gel/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ge/gel/package.nix b/pkgs/by-name/ge/gel/package.nix
index 4c21df0fc6cf..353f6745ea98 100644
--- a/pkgs/by-name/ge/gel/package.nix
+++ b/pkgs/by-name/ge/gel/package.nix
@@ -16,19 +16,18 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "gel";
-  version = "7.3.0";
+  version = "7.7.0";
 
   src = fetchFromGitHub {
     owner = "geldata";
     repo = "gel-cli";
     tag = "v${version}";
-    hash = "sha256-tMbAU6tlyDcAzUQ8FK0Q0V+LgzHAazETtFuC050hObw=";
-    fetchSubmodules = true;
+    hash = "sha256-4dFajTGYczolQXnpcRBPWCD68EUiPVDRGIMwGh/K2UY=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-IWGOh8VbE0rCIRtiAqGlFExd1u80HWyoluquWVRaQoo=";
+    hash = "sha256-4LLGg+f8Q7jskQr/wY0eCDkn9bC+zDpMvyF5D0A1oG4=";
   };
 
   nativeBuildInputs = [
