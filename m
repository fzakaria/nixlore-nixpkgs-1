From: "Kaindl Network" <82705244+kaindlnetwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] Update earlyoom.nix
Date: Mon, 09 Dec 2024 14:48:00 +0000
Message-ID: <363597.patch.5d6b5b9d5774@nixpkgs.nixlore.dev>
In-Reply-To: <363597@nixpkgs.nixlore.dev>
References: <363597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363597/commits/5d6b5b9d5774276d5d03f5285cbd49c3e3e0c47c
X-GitHub-Login: kaindlnetwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unquoted numbers and booleans
---
 nixos/modules/services/system/earlyoom.nix | 40 +++++++++++-----------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
index c0117bc846d3..1255ca7f8dac 100644
--- a/nixos/modules/services/system/earlyoom.nix
+++ b/nixos/modules/services/system/earlyoom.nix
@@ -176,26 +176,26 @@ systemd.services.earlyoom = {
       "CAP_KILL"
       "CAP_IPC_LOCK"
     ];
-    Nice = "-20";
-    OOMScoreAdjust = "-100";
-    Restart = "always";
-    TasksMax = "10";
-    MemoryMax = "50M";
-    DynamicUser = "true";
-    ProtectSystem = "strict";
-    ProtectHome = "true";
-    PrivateDevices = "true";
-    ProtectClock = "true";
-    ProtectHostname = "true";
-    ProtectKernelLogs = "true";
-    ProtectKernelModules = "true";
-    ProtectKernelTunables = "true";
-    ProtectControlGroups = "true";
-    RestrictNamespaces = "true";
-    RestrictRealtime = "true";
-    LockPersonality = "true";
-    PrivateNetwork = "true";
-    IPAddressDeny = "true";
+    Nice = -20;
+    OOMScoreAdjust = -100;
+    Restart = always;
+    TasksMax = 10;
+    MemoryMax = 50M;
+    DynamicUser = true;
+    ProtectSystem = strict;
+    ProtectHome = true;
+    PrivateDevices = true;
+    ProtectClock = true;
+    ProtectHostname = true;
+    ProtectKernelLogs = true;
+    ProtectKernelModules = true;
+    ProtectKernelTunables = true;
+    ProtectControlGroups = true;
+    RestrictNamespaces = true;
+    RestrictRealtime = true;
+    LockPersonality = true;
+    PrivateNetwork = true;
+    IPAddressDeny = true;
     RestrictAddressFamilies = "AF_UNIX";
     SystemCallArchitectures = "native";
     SystemCallFilter = ["@system-service" "~@resources @privileged"];
