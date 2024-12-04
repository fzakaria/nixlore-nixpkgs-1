From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zabbix64: 6.4.15 -> 6.4.20
Date: Wed, 04 Dec 2024 21:28:29 +0000
Message-ID: <361882.patch.5ddd7bfac0fb@nixpkgs.nixlore.dev>
In-Reply-To: <361882@nixpkgs.nixlore.dev>
References: <361882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361882/commits/5ddd7bfac0fbd96034433f25cae1219dced8dd59
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2024-42327.

Changes:
https://www.zabbix.com/rn/rn6.4.20
https://www.zabbix.com/rn/rn6.4.19
https://www.zabbix.com/rn/rn6.4.18
https://www.zabbix.com/rn/rn6.4.17
https://www.zabbix.com/rn/rn6.4.16
---
 pkgs/servers/monitoring/zabbix/versions.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/zabbix/versions.nix b/pkgs/servers/monitoring/zabbix/versions.nix
index d5d5cadc5991..f7a5a7f39973 100644
--- a/pkgs/servers/monitoring/zabbix/versions.nix
+++ b/pkgs/servers/monitoring/zabbix/versions.nix
@@ -5,8 +5,8 @@ generic: {
     vendorHash = null;
   };
   v64 = generic {
-    version = "6.4.15";
-    hash = "sha256-CtmNCuzDVchijinWcop3lGUTVGS2JbiQCbmusyXBQvY=";
+    version = "6.4.20";
+    hash = "sha256-tFsg2Jq8Uaa5YULGUu1kXLkxyJuA3YGeSfJ4DPfOHkk=";
     vendorHash = null;
   };
   v60 = generic {
