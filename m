From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus: 2.49.1 -> 2.51.1
Date: Fri, 29 Mar 2024 06:26:33 +0000
Message-ID: <299922.patch.7c839a2f8582@nixpkgs.nixlore.dev>
In-Reply-To: <299922@nixpkgs.nixlore.dev>
References: <299922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299922/commits/7c839a2f85822f54ec7206418893a67ac2178f6a
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/prometheus/prometheus/compare/v2.49.1...v2.51.1
Changelog: https://github.com/prometheus/prometheus/blob/v2.51.1/CHANGELOG.md
Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/servers/monitoring/prometheus/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
index b511faf42fb6..4fc38829b9de 100644
--- a/pkgs/servers/monitoring/prometheus/default.nix
+++ b/pkgs/servers/monitoring/prometheus/default.nix
@@ -31,10 +31,10 @@
 }:
 
 let
-  version = "2.49.1";
+  version = "2.51.1";
   webUiStatic = fetchurl {
     url = "https://github.com/prometheus/prometheus/releases/download/v${version}/prometheus-web-ui-${version}.tar.gz";
-    hash = "sha256-cHMzu7/WquRvbCUlAs4U6PrLP4PAigdYOyNbvxNoeIA=";
+    hash = "sha256-gBOHNRQPP0Xr/5650RuwUXut4/mt3y8mqCR8/ya4f5w=";
   };
 in
 buildGoModule rec {
@@ -47,10 +47,10 @@ buildGoModule rec {
     owner = "prometheus";
     repo = "prometheus";
     rev = "v${version}";
-    hash = "sha256-cqUyjRL+T7ARGcUWMCaeWMo7DR1gvPp08maNz9a3RG0=";
+    hash = "sha256-2pONNV5MR7gA/oQBoPB8p7R7WVc1SUNNBfRfcPkuexA=";
   };
 
-  vendorHash = "sha256-fDT7YrnUfS93yseo+1mLrSGPBewm7CpcHPCz1kxM6Uo=";
+  vendorHash = "sha256-4eMHOPt0pNQvJUy2zLQhm60oJSc6dwAoyn89A+tnSUA=";
 
   excludedPackages = [ "documentation/prometheus-mixin" ];
 
