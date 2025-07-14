From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] grafanaPlugins.ventura-psychrometric-panel: 5.0.0 -> 5.0.1
Date: Mon, 14 Jul 2025 08:41:11 +0000
Message-ID: <425032.patch.15aaf3717700@nixpkgs.nixlore.dev>
In-Reply-To: <425032@nixpkgs.nixlore.dev>
References: <425032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425032/commits/15aaf371770037777cd2e25d5ea8bbaadc1649fa
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../grafana/plugins/ventura-psychrometric-panel/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/ventura-psychrometric-panel/default.nix b/pkgs/servers/monitoring/grafana/plugins/ventura-psychrometric-panel/default.nix
index 4e75c01cfe1b..c4031ee69b81 100644
--- a/pkgs/servers/monitoring/grafana/plugins/ventura-psychrometric-panel/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/ventura-psychrometric-panel/default.nix
@@ -2,8 +2,8 @@
 
 grafanaPlugin {
   pname = "ventura-psychrometric-panel";
-  version = "5.0.0";
-  zipHash = "sha256-g14Xosk48dslNROidRDRJGzrDSkeB3cr1PxNrsLMEAA=";
+  version = "5.0.1";
+  zipHash = "sha256-WcMgjgDobexUrfZOBmXRWv0FD3us3GgglxRdpo9BecA=";
   meta = with lib; {
     description = "Grafana plugin to display air conditions on a psychrometric chart.";
     license = licenses.bsd3Lbnl;
