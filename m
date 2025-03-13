From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] grafana-alloy: 1.7.1 -> 1.7.2
Date: Thu, 13 Mar 2025 15:50:55 +0000
Message-ID: <389538.patch.de25beed0c76@nixpkgs.nixlore.dev>
In-Reply-To: <389538@nixpkgs.nixlore.dev>
References: <389538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389538/commits/de25beed0c76fe904f9ea1c8809ab01d4b35bc53
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/grafana/alloy/releases/tag/v1.7.2

diff: https://github.com/grafana/alloy/compare/v1.7.1...v1.7.2
---
 pkgs/by-name/gr/grafana-alloy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
index 92286c91e699..41528ca82401 100644
--- a/pkgs/by-name/gr/grafana-alloy/package.nix
+++ b/pkgs/by-name/gr/grafana-alloy/package.nix
@@ -17,17 +17,17 @@
 
 buildGoModule rec {
   pname = "grafana-alloy";
-  version = "1.7.1";
+  version = "1.7.2";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "alloy";
     tag = "v${version}";
-    hash = "sha256-t1YDYQ+0RKHYaL/oE9XGjV7/g28rHO9avL6/CTfMHeE=";
+    hash = "sha256-P97kT14oVvi4IZIfzGfC0ZIuX50EOnFeYyq4F9ZEAg4=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-d9uWbZ+5YSnB3yqL/YZ0ld+8soO3oGb8gttzj3Q7MXs=";
+  vendorHash = "sha256-S6U9wVsNTpqeniQ7Nmg6ImLDHBHxZk2hVMkzANVApB8=";
 
   nativeBuildInputs = [
     fixup-yarn-lock
