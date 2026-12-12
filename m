From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] worktrunk: 0.83.0 -> 0.84.0
Date: Sat, 12 Dec 2026 05:08:03 +0000
Message-ID: <601168.patch.1326213a798f@nixpkgs.nixlore.dev>
In-Reply-To: <601168@nixpkgs.nixlore.dev>
References: <601168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601168/commits/1326213a798fcb8e9a7a05a40029c88fa15a4050
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/worktrunk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/worktrunk/package.nix b/pkgs/by-name/wo/worktrunk/package.nix
index bdec1e971ae8..0f32bcd2a835 100644
--- a/pkgs/by-name/wo/worktrunk/package.nix
+++ b/pkgs/by-name/wo/worktrunk/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "worktrunk";
-  version = "0.83.0";
+  version = "0.84.0";
 
   src = fetchFromGitHub {
     owner = "max-sixty";
     repo = "worktrunk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yAdnbLzbNtWvDbEK4vKSutKxO8fGXlShjaHleFtkzTg=";
+    hash = "sha256-0Mc6Mq7hGDqUYnZvYoVS6zt/Zv7q4F6CE+B9AosPuL4=";
   };
 
-  cargoHash = "sha256-hPFVoWhWv04mxOhKHbMSwNYDqaKmVcZFB0GujcbVk/c=";
+  cargoHash = "sha256-vtTBbYr4BYR9Sp7x21K83raeKodblhKCgKvN+8ock1k=";
 
   cargoBuildFlags = [ "--package=worktrunk" ];
 
