From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jikken: 0.8.1 -> 0.8.1-develop
Date: Sat, 11 Jan 2025 00:30:36 +0000
Message-ID: <372798.patch.d2ee5add2d41@nixpkgs.nixlore.dev>
In-Reply-To: <372798@nixpkgs.nixlore.dev>
References: <372798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372798/commits/d2ee5add2d41ae9e0d18f26aa4d82a00736b2c8e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jikken/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ji/jikken/package.nix b/pkgs/by-name/ji/jikken/package.nix
index 5ecdae5157b0..617d906f2f20 100644
--- a/pkgs/by-name/ji/jikken/package.nix
+++ b/pkgs/by-name/ji/jikken/package.nix
@@ -10,16 +10,16 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "jikken";
-  version = "0.8.1";
+  version = "0.8.1-develop";
 
   src = fetchFromGitHub {
     owner = "jikkenio";
     repo = "jikken";
     rev = "v${version}";
-    hash = "sha256-WJxrCCDe39RYwHb+zbr7ugFsFsP5Uc/arw3s6USQoN4=";
+    hash = "sha256-qvBYYcGIdww8k8DiShqOhfOAwmnpDS1q9sAfB4O2pIQ=";
   };
 
-  cargoHash = "sha256-vyByA05rcGd8/O9PKcIlUF8tq2UkomryW1nFsfqQNlk=";
+  cargoHash = "sha256-PVkSsCRlDGGyCfTLpXIMtF0OIo2bIFjUUekxIMliEXQ=";
 
   nativeBuildInputs = [ pkg-config ];
 
