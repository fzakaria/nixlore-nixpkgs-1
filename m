From: "Cosmic Horror" <CosmicHorrorDev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] to-html: 0.1.4 -> 0.1.6
Date: Fri, 29 Nov 2024 17:59:57 +0000
Message-ID: <360178.patch.8f28ab10cfe3@nixpkgs.nixlore.dev>
In-Reply-To: <360178@nixpkgs.nixlore.dev>
References: <360178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360178/commits/8f28ab10cfe39674cffe01a939d1f21b0c34349d
X-GitHub-Login: CosmicHorrorDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/to-html/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/to-html/package.nix b/pkgs/by-name/to/to-html/package.nix
index 5ddba61276d4..493ceb60a054 100644
--- a/pkgs/by-name/to/to-html/package.nix
+++ b/pkgs/by-name/to/to-html/package.nix
@@ -4,17 +4,17 @@
 }:
 
 rustPlatform.buildRustPackage rec {
-  version = "0.1.4";
+  version = "0.1.6";
   pname = "to-html";
 
   src = fetchFromGitHub {
     owner = "Aloso";
     repo = "to-html";
     rev = "v${version}";
-    hash = "sha256-zkTBjsMFhRz7lVRh8i+XkaJ/qWmTAMPnkH5aDhbHf8U=";
+    hash = "sha256-eNFt9/yK4oHOspNM8PMTewhx8APaHzmgNdrWqrUuQSU=";
   };
 
-  cargoHash = "sha256-hXc+lB3DKnRZkp1U5wW/vPKSZ0c1UknQCAxDfE7Eubg=";
+  cargoHash = "sha256-UxDyk7m6eWvuWPHWUY2OJI59p43/bag8pcZyeGJr/QA=";
 
   # Requires external resources
   doCheck = false;
