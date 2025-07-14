From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] grafanaPlugins.volkovlabs-variable-panel: 3.9.0 -> 4.0.0
Date: Mon, 14 Jul 2025 08:41:14 +0000
Message-ID: <425032.patch.aa6f59dce7eb@nixpkgs.nixlore.dev>
In-Reply-To: <425032@nixpkgs.nixlore.dev>
References: <425032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425032/commits/aa6f59dce7eb2b58dd5b5a141bc5b7dee9535840
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../grafana/plugins/volkovlabs-variable-panel/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/volkovlabs-variable-panel/default.nix b/pkgs/servers/monitoring/grafana/plugins/volkovlabs-variable-panel/default.nix
index 893c3ed635b0..98b4dd69e7c5 100644
--- a/pkgs/servers/monitoring/grafana/plugins/volkovlabs-variable-panel/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/volkovlabs-variable-panel/default.nix
@@ -2,8 +2,8 @@
 
 grafanaPlugin {
   pname = "volkovlabs-variable-panel";
-  version = "3.9.0";
-  zipHash = "sha256-M9upfNMK45dPnouSO6Do3Li833q9NI0H2gc6DaLEsbA=";
+  version = "4.0.0";
+  zipHash = "sha256-fHOo/Au8yPQXIkG/BupNcMpFNgDLRrqpwRpmbq6xYhM=";
   meta = with lib; {
     description = "The Variable panel allows you to have dashboard filters in a separate panel which you can place anywhere on the dashboard.";
     license = licenses.asl20;
