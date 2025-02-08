From: "Zane Weissman" <zweissman@wpi.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update kanata (v1.7.0 -> v1.8.0-prerelease-1)
Date: Sat, 08 Feb 2025 20:59:00 +0000
Message-ID: <380454.patch.7ae0100542f2@nixpkgs.nixlore.dev>
In-Reply-To: <380454@nixpkgs.nixlore.dev>
References: <380454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380454/commits/7ae0100542f2cf7815701e6fccefe10889760b19
X-GitHub-Login: zane-weissman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanata/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kanata/package.nix b/pkgs/by-name/ka/kanata/package.nix
index 0fcefd35c5ce..22c7236ba480 100644
--- a/pkgs/by-name/ka/kanata/package.nix
+++ b/pkgs/by-name/ka/kanata/package.nix
@@ -13,17 +13,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "kanata";
-  version = "1.7.0";
+  version = "1.8.0-prerelease-1";
 
   src = fetchFromGitHub {
     owner = "jtroo";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-cG9so0x0y8CbTxLOxSQwn5vG72KxHJzzTIH4lQA4MvE=";
+    sha256 = "sha256-UAUzKtRF0kmv0yGcmrct2vInX2XVfd3KZ7RTQg+bJr4=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-VKvle1hQae+0Vbvd7Epq3cDqG8OV5J2mowF5lue59oc=";
+  cargoHash = "sha256-TL38If13VthteXehiz1MF9J9qVxVpSn579IQcjABcmg=";
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.IOKit ];
 
