From: "mcnesium" <git@mcnesium.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fosrl-pangolin: 1.27.1 -> 1.28.2
Date: Fri, 11 Dec 2026 14:30:40 +0000
Message-ID: <600838.patch.102d0447771f@nixpkgs.nixlore.dev>
In-Reply-To: <600838@nixpkgs.nixlore.dev>
References: <600838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600838/commits/102d0447771f495f8d21dc79a8a2669bc07534e4
X-GitHub-Login: mcnesium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fosrl/pangolin/compare/1.27.1...1.28.2

Changelog: https://github.com/fosrl/pangolin/releases/tag/1.28.2
---
 pkgs/by-name/fo/fosrl-pangolin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
index db7aa7edd82d..6fba34ab56af 100644
--- a/pkgs/by-name/fo/fosrl-pangolin/package.nix
+++ b/pkgs/by-name/fo/fosrl-pangolin/package.nix
@@ -37,7 +37,7 @@ in
 
 buildNpmPackage (finalAttrs: {
   pname = "pangolin";
-  version = "1.27.1";
+  version = "1.28.2";
   __structuredAttrs = true;
   enableParallelBuilding = true;
 
@@ -45,12 +45,12 @@ buildNpmPackage (finalAttrs: {
     owner = "fosrl";
     repo = "pangolin";
     tag = finalAttrs.version;
-    hash = "sha256-2D9f2sb93c4eTPIH5k/7h6a5uewnha/8N2i2cH7vDiQ=";
+    hash = "sha256-7kTZuG0gH0LEh+cWk59WjpmDQvn8BG+HXaI/mIG9Q38=";
   };
 
   nodejs = nodejs_24;
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-seCi8vqvY/uYD3iVQx5FNxd9AsN6rLNl4ROZ3rbdT0U=";
+  npmDepsHash = "sha256-BDHkiXmObCZ/b70+KyhAbY/k6sz5IUllXhIJ/wD+ci0=";
   npmFlags = [ "--legacy-peer-deps" ];
 
   nativeBuildInputs = [
