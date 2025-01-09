From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] home-assistant: support niko_home_control component
Date: Thu, 09 Jan 2025 11:59:26 +0000
Message-ID: <372349.patch.b4276ef1fd12@nixpkgs.nixlore.dev>
In-Reply-To: <372349@nixpkgs.nixlore.dev>
References: <372349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372349/commits/b4276ef1fd12ec187ac935e95a66cec7a07d73db
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index ab86d5e31c21..d99ccb777c1b 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -3796,7 +3796,8 @@
       ];
     "niko_home_control" =
       ps: with ps; [
-      ]; # missing inputs: nhc
+        nhc
+      ];
     "nilu" =
       ps: with ps; [
         niluclient
@@ -7008,6 +7009,7 @@
     "nibe_heatpump"
     "nice_go"
     "nightscout"
+    "niko_home_control"
     "nina"
     "nmap_tracker"
     "no_ip"
