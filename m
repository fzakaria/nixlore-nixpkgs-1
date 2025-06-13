From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: 11.3.7 -> 11.3.7+security-01, fix CVE-2025-3415
Date: Fri, 13 Jun 2025 10:36:34 +0000
Message-ID: <416418.patch.8e2ce34f970a@nixpkgs.nixlore.dev>
In-Reply-To: <416418@nixpkgs.nixlore.dev>
References: <416418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416418/commits/8e2ce34f970afc06d373df3b184c39465f0b9196
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/grafana/grafana/releases/v11.3.7+security-01
---
 pkgs/servers/monitoring/grafana/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index f3f2415ae2c3..ca55877d6e66 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -35,7 +35,7 @@ let
 in
 buildGoModule rec {
   pname = "grafana";
-  version = "11.3.7";
+  version = "11.3.7+security-01";
 
   subPackages = [
     "pkg/cmd/grafana"
@@ -47,7 +47,7 @@ buildGoModule rec {
     owner = "grafana";
     repo = "grafana";
     rev = "v${version}";
-    hash = "sha256-PR+kc0iTrrvme6IjGpm9ANGq34L9F00R8gipXgwXqRg=";
+    hash = "sha256-NEJhxHZI+9MjBMe6Y1rtjMgVHfSolOahRlJgSlcIKuM=";
   };
 
   # borrowed from: https://github.com/NixOS/nixpkgs/blob/d70d9425f49f9aba3c49e2c389fe6d42bac8c5b0/pkgs/development/tools/analysis/snyk/default.nix#L20-L22
