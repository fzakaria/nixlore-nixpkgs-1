From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] home-assistant: support livisi component
Date: Thu, 09 Jan 2025 11:48:45 +0000
Message-ID: <372347.patch.5557f22ed66a@nixpkgs.nixlore.dev>
In-Reply-To: <372347@nixpkgs.nixlore.dev>
References: <372347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372347/commits/5557f22ed66a2f305d02bc9fc7ed09985e537629
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index ab86d5e31c21..8622a6875a89 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -3145,7 +3145,8 @@
       ];
     "livisi" =
       ps: with ps; [
-      ]; # missing inputs: livisi
+        livisi
+      ];
     "llamalab_automate" =
       ps: with ps; [
       ];
@@ -6913,6 +6914,7 @@
     "linkplay"
     "litejet"
     "litterrobot"
+    "livisi"
     "local_calendar"
     "local_file"
     "local_ip"
