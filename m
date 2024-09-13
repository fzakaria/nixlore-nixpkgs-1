From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-weather: 0.0.3 -> 0.0.4
Date: Fri, 13 Sep 2024 05:28:35 +0000
Message-ID: <341488.patch.9a64284ea4a3@nixpkgs.nixlore.dev>
In-Reply-To: <341488@nixpkgs.nixlore.dev>
References: <341488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341488/commits/9a64284ea4a3aafd9231f435493f60a2aeb14ab4
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://git.fem.gg/cafkafk/nix-weather/releases/tag/v0.0.4

Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 pkgs/by-name/ni/nix-weather/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nix-weather/package.nix b/pkgs/by-name/ni/nix-weather/package.nix
index bd11ba3d624b..ea552ca9e4f4 100644
--- a/pkgs/by-name/ni/nix-weather/package.nix
+++ b/pkgs/by-name/ni/nix-weather/package.nix
@@ -13,7 +13,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "nix-weather";
-  version = "0.0.3";
+  version = "0.0.4";
 
   # fetch from GitHub and not upstream forgejo because cafkafk doesn't want to
   # pay for bandwidth
@@ -21,10 +21,10 @@ rustPlatform.buildRustPackage rec {
     owner = "cafkafk";
     repo = "nix-weather";
     rev = "v${version}";
-    hash = "sha256-deVgDYYIv5SyKrkPAfPgbmQ/n4hYSrK2dohaiR5O0QE=";
+    hash = "sha256-15FUA4fszbAVXop3IyOHfxroyTt9/SkWZsSTUh9RtwY=";
   };
 
-  cargoHash = "sha256-QJybGxqOJid1D6FTy7lvrakkB/Ss3P3JnXtU1UlGlW0=";
+  cargoHash = "sha256-vMeljXNWfFRyeQ4ZQ/Qe1vcW5bg5Y14aEH5HgEwOX3Q=";
   cargoExtraArgs = "-p nix-weather";
 
   nativeBuildInputs = [ pkg-config ];
