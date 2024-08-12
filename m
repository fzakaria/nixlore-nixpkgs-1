From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: support imgw_pib component
Date: Mon, 12 Aug 2024 21:11:58 +0000
Message-ID: <334239.patch.142b144328d3@nixpkgs.nixlore.dev>
In-Reply-To: <334239@nixpkgs.nixlore.dev>
References: <334239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334239/commits/142b144328d38edc62510689ec7633ac938d645c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 2d543219a367..2cfa3a5088ac 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -1851,7 +1851,8 @@
       aioimaplib
     ];
     "imgw_pib" = ps: with ps; [
-    ]; # missing inputs: imgw_pib
+      imgw-pib
+    ];
     "improv_ble" = ps: with ps; [
       aioesphomeapi
       aioruuvigateway
@@ -5165,6 +5166,7 @@
     "image_processing"
     "image_upload"
     "imap"
+    "imgw_pib"
     "incomfort"
     "influxdb"
     "inkbird"
