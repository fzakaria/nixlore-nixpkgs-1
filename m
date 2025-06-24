From: =?utf-8?q?Tom=C3=A1=C5=A1_=C4=8Carneck=C3=BD?= <tomc@caurea.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] biome: 2.0.0 -> 2.0.5
Date: Tue, 24 Jun 2025 08:05:04 +0000
Message-ID: <419485.patch.5c26366d301d@nixpkgs.nixlore.dev>
In-Reply-To: <419485@nixpkgs.nixlore.dev>
References: <419485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419485/commits/5c26366d301d3ba476addef5ce03bb5640096bc4
X-GitHub-Login: wereHamster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/biome/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/biome/package.nix b/pkgs/by-name/bi/biome/package.nix
index 82232fc576a7..84ceaaed0544 100644
--- a/pkgs/by-name/bi/biome/package.nix
+++ b/pkgs/by-name/bi/biome/package.nix
@@ -10,17 +10,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "biome";
-  version = "2.0.0";
+  version = "2.0.5";
 
   src = fetchFromGitHub {
     owner = "biomejs";
     repo = "biome";
     rev = "@biomejs/biome@${finalAttrs.version}";
-    hash = "sha256-2oHEaHKTyD+j34Or/Obb0pPGpEXEgSq6wowyYVV6DqI=";
+    hash = "sha256-hpInQevU5T3fop7nuJmj+DPdCLi94c0USVf0Dqj9Duc=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-jh7LlX7Ip2oy5NcXHfFkGeyJVGeu4Y0HqN690bok+/E=";
+  cargoHash = "sha256-niPxSegKcqpmWGML0dauodup0zVZPAInk+CQjH9reZc=";
 
   nativeBuildInputs = [ pkg-config ];
 
