From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: 13.3.2 -> 13.3.3
Date: Fri, 11 Dec 2026 12:08:58 +0000
Message-ID: <600760.patch.6ed36c846126@nixpkgs.nixlore.dev>
In-Reply-To: <600760@nixpkgs.nixlore.dev>
References: <600760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600760/commits/6ed36c8461266ef1e7c94bd49ebf2d4c43390955
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/grafana/grafana/releases/tag/v13.3.3
---
 pkgs/by-name/gr/grafana/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grafana/package.nix b/pkgs/by-name/gr/grafana/package.nix
index 0eb7570b06c8..2dc69cf46d69 100644
--- a/pkgs/by-name/gr/grafana/package.nix
+++ b/pkgs/by-name/gr/grafana/package.nix
@@ -28,7 +28,7 @@ let
 in
 buildGo127Module (finalAttrs: {
   pname = "grafana";
-  version = "13.3.2";
+  version = "13.3.3";
 
   subPackages = [
     "pkg/cmd/grafana"
@@ -38,7 +38,7 @@ buildGo127Module (finalAttrs: {
     owner = "grafana";
     repo = "grafana";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-v4kVF3ebNHqEjT4C621jvem/DSDeZKpkKbHsRpdWUEE=";
+    hash = "sha256-VJczWGY+6bxnzdLO6r2ifZqzZCBarwUZQseZWq4+pk0=";
   };
 
   # borrowed from: https://github.com/NixOS/nixpkgs/blob/d70d9425f49f9aba3c49e2c389fe6d42bac8c5b0/pkgs/development/tools/analysis/snyk/default.nix#L20-L22
@@ -58,7 +58,7 @@ buildGo127Module (finalAttrs: {
   # Since this is not a dependency attribute the buildPackages has to be specified.
   offlineCache = buildPackages.yarn-berry_4-fetcher.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-Z9VZT+GP1UhGW+16T0RSTpQxv4qd8/V+HAQFAVBGy7E=";
+    hash = "sha256-BONjdYEMqnywExr84Cp4j2lnFG7DILropD1cl0+OUuA=";
   };
 
   disallowedRequisites = [ finalAttrs.offlineCache ];
