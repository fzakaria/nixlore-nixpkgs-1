From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aiken: 1.0.29-alpha -> 1.1.0
Date: Wed, 04 Sep 2024 01:47:52 +0000
Message-ID: <339385.patch.241f447ef8e7@nixpkgs.nixlore.dev>
In-Reply-To: <339385@nixpkgs.nixlore.dev>
References: <339385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339385/commits/241f447ef8e73643db0cd2f74e4f19c18a53a5f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aiken/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ai/aiken/package.nix b/pkgs/by-name/ai/aiken/package.nix
index 3ebdb3706b55..3ac72f638841 100644
--- a/pkgs/by-name/ai/aiken/package.nix
+++ b/pkgs/by-name/ai/aiken/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "aiken";
-  version = "1.0.29-alpha"; # all releases are 'alpha'
+  version = "1.1.0"; # all releases are 'alpha'
 
   src = fetchFromGitHub {
     owner = "aiken-lang";
     repo = "aiken";
     rev = "v${version}";
-    hash = "sha256-fikXypc9HKil4Ut4jdgQtTTy/CHEogEpDprwdTgd9b4=";
+    hash = "sha256-5wPF67S3XXY/mxuYaxrUrfysb9yQl2fX5PZ89H4xNkI=";
   };
 
-  cargoHash = "sha256-UWDPXnq2k/PoogrfuW93ieRW8AfuNIEfri9Jo6gHkdg=";
+  cargoHash = "sha256-yBi6h6XuyI0r4Ru/aa0LRPgyMetzlEJyvB/DgizzkDU=";
 
   buildInputs =
     [ openssl ]
