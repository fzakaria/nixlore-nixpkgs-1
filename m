From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] statix: 0.6.0-unstable-2026-11-20 -> push-unstable-2026-12-11
Date: Sat, 12 Dec 2026 16:18:23 +0000
Message-ID: <601414.patch.f3f2c34c9c41@nixpkgs.nixlore.dev>
In-Reply-To: <601414@nixpkgs.nixlore.dev>
References: <601414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601414/commits/f3f2c34c9c417fca18a506d8dd07bbcae5186f69
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212161823.4Od2a_CC7GdYUAEc-rhlAzse4W-s1ftMhzC1Mji6qlM@z>

---
 pkgs/by-name/st/statix/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/statix/package.nix b/pkgs/by-name/st/statix/package.nix
index c0a91ffa0c13..f408d2070be5 100644
--- a/pkgs/by-name/st/statix/package.nix
+++ b/pkgs/by-name/st/statix/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "statix";
-  version = "0.6.0-unstable-2026-11-20";
+  version = "push-unstable-2026-12-11";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "molybdenumsoftware";
     repo = "statix";
-    rev = "c31c2cb294a60de6eeb6ef6e15c814b0960b06cd";
-    hash = "sha256-Hy9iwiAPmIbuCOY6CwgOPIeFpyQGw35ky3IMF79UqEU=";
+    rev = "a1dcd6254b73c3f8bc8990bf196fe9aff765a1d9";
+    hash = "sha256-kHKNStSU5P+3TUIT5wU1NL48+DN4EDYljMJUhFhmPt0=";
   };
 
-  cargoHash = "sha256-VkxBhBv0GtRZ3YMctYBQ3194+HXukfdRv9bEqdvsFz8=";
+  cargoHash = "sha256-U7LiL5Oh43yKV5jWB7Vsbv4ufDNROMZHSU3jxH3md6M=";
 
   nativeCheckInputs = [ gitMinimal ];
 
