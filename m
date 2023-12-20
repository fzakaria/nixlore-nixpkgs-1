From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: 9.5.13 -> 9.5.15
Date: Wed, 20 Dec 2023 17:49:46 +0000
Message-ID: <275696.patch.3390e61320f4@nixpkgs.nixlore.dev>
In-Reply-To: <275696@nixpkgs.nixlore.dev>
References: <275696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275696/commits/3390e61320f4adcf7b66f49bdb82cabb4b561b2c
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLogs:
* https://github.com/grafana/grafana/releases/tag/v9.5.15
* https://github.com/grafana/grafana/releases/tag/v9.5.14
---
 pkgs/servers/monitoring/grafana/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index 2c26b35819ae..eea45347fe9e 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -2,7 +2,7 @@
 
 buildGoModule rec {
   pname = "grafana";
-  version = "9.5.13";
+  version = "9.5.15";
 
   excludedPackages = [ "alert_webhook_listener" "clean-swagger" "release_publisher" "slow_proxy" "slow_proxy_mac" "macaron" "devenv" ];
 
@@ -10,15 +10,15 @@ buildGoModule rec {
     rev = "v${version}";
     owner = "grafana";
     repo = "grafana";
-    hash = "sha256-4TGSE+u6dRmWNujWCc8WA3VuwLoVe+LbyvkTNCkeU80=";
+    hash = "sha256-+eZscf5c8Q7mJ1lW/7SmyvK8o26bHtcDL/6mckPni3M=";
   };
 
   srcStatic = fetchurl {
     url = "https://dl.grafana.com/oss/release/grafana-${version}.linux-amd64.tar.gz";
-    hash = "sha256-21OgCso3BpiYKTIHOxmnifSlW5DCswI/HaXlf9Y1leE=";
+    hash = "sha256-D/9yJmoOJlksghPeVJw9bbcjgHb3kV/y13TWuKyqmHs=";
   };
 
-  vendorHash = "sha256-zwuUv3nDNrmrTUTAF43m5/el2eBLj8sIPOD3GV6BK34=";
+  vendorHash = "sha256-YrQs/GzeMPY8PVtgY8wNvQ0PIg7aSkk+mZiMETPq6SM=";
 
   nativeBuildInputs = [ wire ];
 
