From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/35] cosmic-panel: 1.11.0 -> 1.12.0
Date: Wed, 09 Dec 2026 11:20:37 +0000
Message-ID: <599787.patch.84820a6b50e8@nixpkgs.nixlore.dev>
In-Reply-To: <599787@nixpkgs.nixlore.dev>
References: <599787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599787/commits/84820a6b50e89acf2032b4b0dbd6530be200ba08
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209112037.B5RY8q24jTRecBHveupRyB9m6BsDNZp7JdRi6DdGWTc@z>

Diff: https://github.com/pop-os/cosmic-panel/compare/epoch-1.11.0...epoch-1.12.0
(cherry picked from commit 7ecd0461c0da9136b5b4e6507293a7aeddf423a1)
---
 pkgs/by-name/co/cosmic-panel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-panel/package.nix b/pkgs/by-name/co/cosmic-panel/package.nix
index c995338fbf7c..b3dbb575e65f 100644
--- a/pkgs/by-name/co/cosmic-panel/package.nix
+++ b/pkgs/by-name/co/cosmic-panel/package.nix
@@ -11,17 +11,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-panel";
-  version = "1.11.0";
+  version = "1.12.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-panel";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-ZIAgfHBXUUkNvSVdqEBLw23cWImjGWq8aC+hIhz8V2o=";
+    hash = "sha256-dOoCSxd1rNvo1L2bmdtGsW+qzuJEqs60qwTR4znv0PY=";
   };
 
-  cargoHash = "sha256-CLADoxPiLbjh+fyjacX3chTEn9a0giACR1XuFjVnrOo=";
+  cargoHash = "sha256-zp2s8UIpeJI04r3q8TgmzwhInRq8EulU1Fr/XVWNvD0=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
