From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: 11.5.0 -> 11.5.1
Date: Mon, 03 Feb 2025 15:52:59 +0000
Message-ID: <379126.patch.7d18f518c968@nixpkgs.nixlore.dev>
In-Reply-To: <379126@nixpkgs.nixlore.dev>
References: <379126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379126/commits/7d18f518c9688d4a0ff2b258196a3a67c40e918c
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/grafana/grafana/compare/v11.5.1...v11.5.1
---
 pkgs/servers/monitoring/grafana/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index 9b87d7540547..8460614e2f8d 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -31,7 +31,7 @@ let
 in
 buildGoModule rec {
   pname = "grafana";
-  version = "11.5.0";
+  version = "11.5.1";
 
   subPackages = [
     "pkg/cmd/grafana"
@@ -43,7 +43,7 @@ buildGoModule rec {
     owner = "grafana";
     repo = "grafana";
     rev = "v${version}";
-    hash = "sha256-c0C+/mH5PojwE86ni5huLPoymloeLOGCiutvSPcKobs=";
+    hash = "sha256-s3yU+S6fGgWHA5GrZQsJ6klOcyUxMi5AS+3ykSRbMQk=";
   };
 
   # borrowed from: https://github.com/NixOS/nixpkgs/blob/d70d9425f49f9aba3c49e2c389fe6d42bac8c5b0/pkgs/development/tools/analysis/snyk/default.nix#L20-L22
