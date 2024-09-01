From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_grafanaPlugins.grafana-clickhouse-datasource:_3.3.0?= =?utf-8?q?_=E2=86=92_4.3.2?=
Date: Sun, 01 Sep 2024 14:30:40 +0000
Message-ID: <338820.patch.7f616a3e6d56@nixpkgs.nixlore.dev>
In-Reply-To: <338820@nixpkgs.nixlore.dev>
References: <338820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338820/commits/7f616a3e6d56efe45456239ba08837f91710b2de
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/grafana-clickhouse-datasource/default.nix  | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-clickhouse-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-clickhouse-datasource/default.nix
index 2ebc9834e27b..b5eeb1a6e471 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-clickhouse-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-clickhouse-datasource/default.nix
@@ -2,12 +2,12 @@
 
 grafanaPlugin rec {
   pname = "grafana-clickhouse-datasource";
-  version = "3.3.0";
+  version = "4.3.2";
   zipHash = {
-    x86_64-linux = "sha256-FkOX/2vPmLtxe/oOISldlVhayy7AwfFxLeiwJ5TNgYY=";
-    aarch64-linux = "sha256-4rCj+NaKPZbuVohlKmSf1M6n5ng9HZMrwzBCgLPdiok=";
-    x86_64-darwin = "sha256-bpey6EwwAqXgxjvjJ6ou4rinidHCpUr+Z89YpAZK7z8=";
-    aarch64-darwin = "sha256-u/U2lu4szf9JFt/zfhGmWKH2OUqpJDNaSI69EDdi1+w=";
+    x86_64-linux = "sha256-bpsa99dyCgae0T0b0YpnY5PUb1zWeJKufg3zzkpM4n8=";
+    aarch64-linux = "sha256-3cHews7A6vTH7YOzr8TFDLnOfG+dlPqHs75uERQSpaU=";
+    x86_64-darwin = "sha256-x/Ug9msOGkdia5n7R8blwTMRl+fiIQ03pMib82OyvQU";
+    aarch64-darwin = "sha256-2+5SLldZ6EaSbIMtowxoSzmW39tytTUECoDtGP9SfJE=";
   };
   meta = with lib; {
     description = "Connects Grafana to ClickHouse";
