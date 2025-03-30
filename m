From: "qvalentin" <valentin.theodor@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] nixos/spliit: remove mdDoc
Date: Sun, 30 Mar 2025 14:08:27 +0000
Message-ID: <394621.patch.d1b20ab7469b@nixpkgs.nixlore.dev>
In-Reply-To: <394621@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621/commits/d1b20ab7469ba3594d24fb818d03de1ed3c6d4ae
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/spliit.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/spliit.nix b/nixos/modules/services/web-apps/spliit.nix
index a5c64c77207a..f10d68cc6bc2 100644
--- a/nixos/modules/services/web-apps/spliit.nix
+++ b/nixos/modules/services/web-apps/spliit.nix
@@ -20,25 +20,25 @@ in
     port = mkOption {
       type = types.port;
       default = 3000;
-      description = mdDoc "Port to listen on.";
+      description = "Port to listen on.";
     };
 
     user = mkOption {
       type = types.str;
       default = "spliit";
-      description = mdDoc "User account under which Spliit runs.";
+      description = "User account under which Spliit runs.";
     };
 
     group = mkOption {
       type = types.str;
       default = "spliit";
-      description = mdDoc "Group under which Spliit runs.";
+      description = "Group under which Spliit runs.";
     };
 
     openFirewall = mkOption {
       type = types.bool;
       default = false;
-      description = mdDoc "Whether to open the firewall for the specified port.";
+      description = "Whether to open the firewall for the specified port.";
     };
 
     configureNginx = mkOption {
