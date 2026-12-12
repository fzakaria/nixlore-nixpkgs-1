From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webpack-cli: 7.3.1 -> 7.3.3
Date: Sat, 12 Dec 2026 10:39:24 +0000
Message-ID: <601237.patch.4e603a8e1678@nixpkgs.nixlore.dev>
In-Reply-To: <601237@nixpkgs.nixlore.dev>
References: <601237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601237/commits/4e603a8e167868c0529d8a4f328cb1f33536d2aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webpack-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/webpack-cli/package.nix b/pkgs/by-name/we/webpack-cli/package.nix
index 8fb13007b199..21e07978eb1f 100644
--- a/pkgs/by-name/we/webpack-cli/package.nix
+++ b/pkgs/by-name/we/webpack-cli/package.nix
@@ -7,19 +7,19 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "webpack-cli";
-  version = "7.3.1";
+  version = "7.3.3";
 
   src = fetchFromGitHub {
     owner = "webpack";
     repo = "webpack-cli";
     tag = "webpack-cli@${finalAttrs.version}";
-    hash = "sha256-WAfjDPGgoLkwth7UzQpOw44RGf524BysV4i62OiVM28=";
+    hash = "sha256-uSr1XGu7WTk32LYYMDnUnPIJwjUJ3xnXVe/amZFmX6w=";
   };
 
   npmWorkspace = "packages/webpack-cli";
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-UbsO5I4cHFMJ7PX7V2X/r5N0rpPwm+QPCEVhxO/UZHg=";
+  npmDepsHash = "sha256-9NZI+3L2y3RDk/pdhwl/X+GX9ycIt4SLtck6UInCzqU=";
   npmFlags = [ "--legacy-peer-deps" ];
 
   # `npmBuildHook` runs the workspace's build script but we don't want that here since it doesn't have that
