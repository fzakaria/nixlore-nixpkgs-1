From: "Soanvig" <soanvig@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rio: 0.1.17 -> 0.2.4
Date: Wed, 27 Nov 2024 16:55:02 +0000
Message-ID: <359621.patch.178ee76b7f7d@nixpkgs.nixlore.dev>
In-Reply-To: <359621@nixpkgs.nixlore.dev>
References: <359621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359621/commits/178ee76b7f7da79a9d53e8d1e8b48675fca150bf
X-GitHub-Login: soanvig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/raphamorim/rio/releases/tag/v0.2.0
https://github.com/raphamorim/rio/releases/tag/v0.2.1
https://github.com/raphamorim/rio/releases/tag/v0.2.2
https://github.com/raphamorim/rio/releases/tag/v0.2.3
https://github.com/raphamorim/rio/releases/tag/v0.2.4
---
 pkgs/by-name/ri/rio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/rio/package.nix b/pkgs/by-name/ri/rio/package.nix
index 7c6a6094b12b..aa52e7d23866 100644
--- a/pkgs/by-name/ri/rio/package.nix
+++ b/pkgs/by-name/ri/rio/package.nix
@@ -54,16 +54,16 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "rio";
-  version = "0.1.17";
+  version = "0.2.4";
 
   src = fetchFromGitHub {
     owner = "raphamorim";
     repo = "rio";
     rev = "v${version}";
-    hash = "sha256-10E7tIuix0BGKFbADLhcReRC01FXV/dBivJjfSe/X/c=";
+    hash = "sha256-dH/r6Bumis8WOM/c/FAvFD2QYuMeHWOMQuU6zLWrlaM=";
   };
 
-  cargoHash = "sha256-yGOvY5+ThSey/k8ilTTC0CzaOIJtc4hDYmdrHJC3HyE=";
+  cargoHash = "sha256-ERB8l5WCgk6oLLWcI99mfGrWIQvsHH4bhaaCS3VqQTs=";
 
   nativeBuildInputs =
     [
